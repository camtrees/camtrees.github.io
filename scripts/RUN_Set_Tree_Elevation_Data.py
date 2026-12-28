##########################################################################################
## Program  : RUN_Set_Tree_Elevation_Data.py
##
## Purpose  : Update missing elevation_in_feet in tree and cc_tree.
##
## Note     : Gets SRTM elevation data through the pyhigh Python package.
##
## Requires : pyhigh Python Package
##
## Author   : Ken Rosenberry <ken.rosenberry@gmail.com>
##
## Revised  : 2026-03-05 Initial Version
##            2026-06-11 Now using Neon CAMorg 'camtrees' database as the master
##            2026-07-09 Use .env file to load database connection parameters
##            2026-07-20 Add capability to use either the Neon CAMTREES master
##                       database or the KENSTER backup database
##            2026-07-22 Changes for using config.py file
##            2026-09-04 Changes for using updated config.py and .env files
##            2026-09-04 Using psycopg (version 3) vs psycopg2
##            2026-11-14 Add batch lookup, validation, and failure reporting
##            2026-11-15 Add identifying log header and footer banners
##########################################################################################

from dataclasses import dataclass
import math

import psycopg
from psycopg import sql
from pyhigh import get_elevation, get_elevation_batch

# Load the writable database URL selected by config.py.
from config import DB_HOST_WRITE


METERS_TO_FEET = 3.280839895
BANNER_LINE = "=" * 133

# SRTM elevation files use -32768 to indicate a location with no elevation data.
SRTM_VOID_ELEVATION_METERS = -32768


def print_run_header():
    """Identify the elevation-maintenance program at the start of its log."""
    print(f"\n{BANNER_LINE}")
    print("STARTING NIGHTLY MAINTENANCE: SET MISSING TREE ELEVATIONS")
    print("PROGRAM: RUN_Set_Tree_Elevation_Data.py")
    print(BANNER_LINE)


def print_run_footer(status):
    """Identify the elevation-maintenance program and outcome at log end."""
    print(f"\n{BANNER_LINE}")
    print("FINISHED NIGHTLY MAINTENANCE: SET MISSING TREE ELEVATIONS")
    print(f"PROGRAM: RUN_Set_Tree_Elevation_Data.py | STATUS: {status}")
    print(BANNER_LINE)


@dataclass(frozen=True)
class TreeElevationCandidate:
    """A tree whose coordinates may be used to fill its missing elevation."""

    tree_id: int
    site_id: int | None
    tag_id: str
    longitude: object
    latitude: object
    table_name: str = "tree"

    @property
    def key(self):
        # The two tables have independent primary-key sequences.
        return self.table_name, self.tree_id

    @property
    def description(self):
        identifier = (
            f"Site ID: {self.site_id}, Tag ID: {self.tag_id}"
            if self.table_name == "tree"
            else f"CC Tree ID: {self.tag_id}"
        )
        return f"{self.table_name} database ID {self.tree_id} ({identifier})"


def get_trees_with_missing_elevations(cursor):
    """Return candidates from both tree tables, in predictable table/ID order."""
    cursor.execute(
        "SELECT id, site_id, tag_id, longitude, latitude "
        "FROM tree "
        "WHERE elevation_in_feet IS NULL "
        "AND longitude IS NOT NULL "
        "AND latitude IS NOT NULL "
        "ORDER BY id;"
    )
    trees = [TreeElevationCandidate(*row) for row in cursor.fetchall()]
    cursor.execute(
        "SELECT id, NULL::integer, cc_tree_id, longitude, latitude "
        "FROM cc_tree "
        "WHERE elevation_in_feet IS NULL "
        "AND longitude IS NOT NULL "
        "AND latitude IS NOT NULL "
        "ORDER BY id;"
    )
    trees.extend(TreeElevationCandidate(*row, table_name="cc_tree")
                 for row in cursor.fetchall())
    return trees


def validated_coordinates(tree):
    """Return latitude and longitude as floats, or None when they are invalid."""
    try:
        latitude = float(tree.latitude)
        longitude = float(tree.longitude)
    except (TypeError, ValueError, OverflowError):
        return None

    if not math.isfinite(latitude) or not math.isfinite(longitude):
        return None
    if not -90 <= latitude <= 90 or not -180 <= longitude <= 180:
        return None

    return latitude, longitude


def valid_elevation(elevation):
    """Return a finite elevation, allowing legitimate values below sea level."""
    try:
        elevation = float(elevation)
    except (TypeError, ValueError, OverflowError):
        return None

    if not math.isfinite(elevation):
        return None
    if elevation == SRTM_VOID_ELEVATION_METERS:
        return None

    return elevation


def lookup_elevations(trees):
    """Look up elevations in a batch, with individual retries after batch failure."""
    valid_trees = []
    invalid_trees = []

    for tree in trees:
        coordinates = validated_coordinates(tree)
        if coordinates is None:
            invalid_trees.append(tree)
            print(
                f"Invalid coordinates for {tree.description}: "
                f"Longitude: {tree.longitude}, Latitude: {tree.latitude}."
            )
            continue
        valid_trees.append((tree, coordinates))

    elevations = {}
    lookup_failures = []
    coordinate_list = [coordinates for _, coordinates in valid_trees]

    if coordinate_list:
        try:
            batch_results = get_elevation_batch(coordinate_list)
            if len(batch_results) != len(valid_trees):
                raise RuntimeError(
                    "The elevation service returned an unexpected number of results."
                )

            for (tree, _), result in zip(valid_trees, batch_results):
                elevation = valid_elevation(result)
                if elevation is None:
                    lookup_failures.append(tree)
                    print(
                        f"No valid elevation was returned for {tree.description}."
                    )
                else:
                    elevations[tree.key] = elevation
        except Exception as batch_error:
            # A single unavailable or corrupt SRTM tile can make a batch fail.
            # Retry one tree at a time so trees in other tiles can still update.
            print(
                "The batch elevation lookup failed; retrying each tree separately. "
                f"Reason: {batch_error}"
            )
            for tree, (latitude, longitude) in valid_trees:
                try:
                    elevation = valid_elevation(
                        get_elevation(lat=latitude, lon=longitude)
                    )
                    if elevation is None:
                        raise ValueError("No valid elevation was returned.")
                    elevations[tree.key] = elevation
                except Exception as lookup_error:
                    lookup_failures.append(tree)
                    print(
                        f"Elevation lookup failed for {tree.description}. "
                        f"Reason: {lookup_error}"
                    )

    return elevations, invalid_trees, lookup_failures


def update_tree_elevations(cursor, trees, elevations):
    """Store retrieved elevations without overwriting concurrent changes."""
    trees_updated = 0
    concurrently_skipped = 0
    database_failures = []

    for tree in trees:
        elevation_meters = elevations.get(tree.key)
        if elevation_meters is None:
            continue

        elevation_feet = elevation_meters * METERS_TO_FEET
        try:
            # Coordinates may have been corrected while the lookup was running.
            cursor.execute(
                sql.SQL("UPDATE {} "
                "SET elevation_in_feet = %s "
                "WHERE id = %s AND elevation_in_feet IS NULL "
                "AND longitude = %s AND latitude = %s;").format(sql.Identifier(tree.table_name)),
                (elevation_feet, tree.tree_id, tree.longitude, tree.latitude),
            )
        except psycopg.Error as database_error:
            database_failures.append(tree)
            print(
                f"Database update failed for {tree.description}. "
                f"Reason: {database_error}"
            )
            continue

        if cursor.rowcount == 1:
            trees_updated += 1
            print(
                f"Updated {tree.description} "
                f"(Longitude: {tree.longitude}, Latitude: {tree.latitude}) "
                f"with Elevation: {elevation_feet} Feet"
            )
        else:
            # Another process may have supplied an elevation or corrected GPS.
            concurrently_skipped += 1
            print(
                f"Skipped {tree.description} because the row or GPS data changed."
            )

    return trees_updated, concurrently_skipped, database_failures


def run_elevation_maintenance():
    """Find trees with missing elevations and update every valid candidate."""
    if not DB_HOST_WRITE:
        raise RuntimeError(
            "A writable database URL is required. Configure CAMTREES_WRITE_URL "
            "or KENSTER_WRITE_URL for the database selected in config.py."
        )

    # Autocommit preserves each successful update even if a later tree fails.
    with psycopg.connect(DB_HOST_WRITE, autocommit=True) as connection:
        with connection.cursor() as cursor:
            trees = get_trees_with_missing_elevations(cursor)

            if not trees:
                print(
                    "\n######################################################################"
                    "\n## No trees found with NULL elevation and GPS coordinates provided. ##"
                    "\n######################################################################"
                )
                return "COMPLETED - NO TREES TO UPDATE"

            print(
                "\n###########################################################################"
                f"\n## Found {len(trees)} trees with NULL elevation and GPS coordinates provided. ##"
                "\n###########################################################################"
            )
            for table_name in ("tree", "cc_tree"):
                count = sum(tree.table_name == table_name for tree in trees)
                print(f"  {table_name}: {count} candidate(s)")

            elevations, invalid_trees, lookup_failures = lookup_elevations(trees)
            updated, concurrent_skips, database_failures = update_tree_elevations(
                cursor, trees, elevations
            )

    total_failures = (
        len(invalid_trees) + len(lookup_failures) + len(database_failures)
    )
    print(
        "\nElevation maintenance summary:"
        f"\n  Trees selected:             {len(trees)}"
        f"\n  Trees updated:              {updated}"
        f"\n  Invalid coordinates:        {len(invalid_trees)}"
        f"\n  Elevation lookup failures:  {len(lookup_failures)}"
        f"\n  Database update failures:   {len(database_failures)}"
        f"\n  Concurrent updates skipped: {concurrent_skips}"
    )

    # Make the GitHub Actions step visibly fail while retaining successful rows.
    if total_failures:
        raise RuntimeError(
            f"Elevation maintenance completed with {total_failures} failure(s)."
        )

    return "COMPLETED SUCCESSFULLY"


def main():
    """Print consistent log banners while preserving every original exception."""
    print_run_header()
    run_status = "FAILED"

    try:
        run_status = run_elevation_maintenance()
    finally:
        # The footer still appears when an exception propagates to GitHub Actions.
        print_run_footer(run_status)


if __name__ == "__main__":
    main()
