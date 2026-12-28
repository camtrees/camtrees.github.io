###############################################################################
## Program  : RUN_Import_EpiCollect_Chestnut_Chasers_Data.py
## Purpose  : Import Chestnut Chasers observations into CAMTREES.
###############################################################################

from ast import literal_eval
from datetime import datetime
import json
import math
from zoneinfo import ZoneInfo

import pandas as pd
import psycopg
from psycopg import sql

from config import (
    CHASE_CLIENT_ID, CHASE_CLIENT_SECRET, CHASE_PROJECT_NAME,
    CHASE_PROJECT_SLUG, DB_HOST_WRITE, KR_TESTING,
)
from epicollect_import_runner import (
    EpicollectImportConfig, normalize_text, run_epicollect_import,
)
from print_functions import print_with_separator_line


CC_TREE_MATCH_TOLERANCE_METERS = 4.0

IMPORT_CONFIG = EpicollectImportConfig(
    project_key="chase",
    client_id=CHASE_CLIENT_ID,
    client_secret=CHASE_CLIENT_SECRET,
    project_name=CHASE_PROJECT_NAME,
    project_slug=CHASE_PROJECT_SLUG,
    token_file="epicollect_cam_chestnut_chasers_access_token",
    map_index=1,
    string_columns=(
        "owner_last_name", "owner_first_name", "owner_phone_number", "owner_email",
        "alt_con_last_name", "alt_con_first_name", "alt_con_phone_number", "alt_con_email",
        "viewing_restriction", "cc_tree_id", "tacf_tree_id", "treesnap_tree_id",
        "tree_street_address", "tree_town", "tree_state", "how_to_find_tree",
        "access_path", "access_level", "form", "pollination_method", "harvest_method",
        "sun_availability", "tree_density", "planted_or_wild", "final_comments",
        "health", "nuts_present", "photo_1", "photo_2",
    ),
    parameterized_sql=True,
    log_dataframe=True,
)

# These fields correspond to the reviewed INSERT and UPDATE function arguments.
TREE_TEXT_FIELDS = (
    "owner_last_name", "owner_first_name", "owner_phone_number", "owner_email",
    "alt_con_last_name", "alt_con_first_name", "alt_con_phone_number", "alt_con_email",
    "viewing_restriction", "tacf_tree_id", "treesnap_tree_id", "tree_street_address",
    "tree_town", "tree_state", "how_to_find_tree", "access_path", "access_level",
    "form", "pollination_method", "harvest_method", "sun_availability",
    "tree_density", "planted_or_wild",
)
TREE_BOOLEAN_FIELDS = (
    "large_truck_access", "leaf_collected", "leaf_punch_collected", "planted_trees_nearby",
)
HEALTH_BOOLEAN_FIELDS = ("peeling_bark", "last_years_nuts", "catkins", "blossoms")
# EpiCollect field name and corresponding SQL function suffix.
JOIN_FIELDS = (
    ("significant_damage", "damage"),
    ("sprouting_evident", "sprouting"),
    ("blight_visible", "blight"),
)


def required_text(value, field):
    result = normalize_text(value)
    if result is None:
        raise ValueError(f"{field} is required")
    return result


def optional_number(value, field, *, integer=False, minimum=None, maximum=None):
    text = normalize_text(value)
    if text is None:
        return None
    try:
        number = float(text)
    except ValueError:
        raise ValueError(f"Invalid numeric value for {field}") from None
    if not math.isfinite(number) or (integer and not number.is_integer()):
        raise ValueError(f"Invalid numeric value for {field}")
    if (minimum is not None and number < minimum) or (maximum is not None and number > maximum):
        raise ValueError(f"Value outside allowed range for {field}")
    return int(number) if integer else number


def optional_boolean(value, field):
    # Some EpiCollect maps represent a Yes/No answer as a single-item list.
    if isinstance(value, (list, tuple)):
        if not value:
            return None
        if len(value) != 1:
            raise ValueError(f"Invalid Yes/No value for {field}")
        value = value[0]
    text = normalize_text(value)
    if text is None:
        return None
    if text.lower() in ("yes", "true"):
        return True
    if text.lower() in ("no", "false"):
        return False
    raise ValueError(f"Invalid Yes/No value for {field}")


def gps_values(value):
    """Extract a GPS reading from EpiCollect's structured gps_location field."""
    if value is None or (pd.api.types.is_scalar(value) and pd.isna(value)):
        value = {}
    elif isinstance(value, str):
        value = value.strip()
        if not value:
            value = {}
        else:
            try:
                value = json.loads(value)
            except json.JSONDecodeError:
                # Also accept the Python dictionary representation shown in logs.
                try:
                    value = literal_eval(value)
                except (ValueError, SyntaxError):
                    raise ValueError("Invalid gps_location dictionary") from None
    if value is None:
        value = {}
    if not isinstance(value, dict):
        raise ValueError("gps_location must be a dictionary")

    # The UTM values are not needed by CAMTREES; PostGIS uses longitude/latitude.
    return {
        "longitude": optional_number(value.get("longitude"), "longitude", minimum=-180, maximum=180),
        "latitude": optional_number(value.get("latitude"), "latitude", minimum=-90, maximum=90),
        "accuracy_gps_location": optional_number(
            value.get("accuracy"), "accuracy_gps_location", integer=True, minimum=0,
        ),
    }


def eastern_date(value, field):
    text = required_text(value, field)
    try:
        timestamp = pd.Timestamp(text)
        if pd.isna(timestamp):
            raise ValueError
        if timestamp.tzinfo is None:
            timestamp = timestamp.tz_localize("UTC")
        return timestamp.tz_convert(ZoneInfo("America/New_York")).date()
    except (ValueError, TypeError, OverflowError):
        raise ValueError(f"Invalid timestamp for {field}") from None


def observed_date(value):
    text = required_text(value, "date_observed")
    for pattern in ("%Y/%m/%d", "%Y-%m-%d"):
        try:
            return datetime.strptime(text, pattern).date()
        except ValueError:
            continue
    raise ValueError("Invalid date_observed; expected YYYY/MM/DD")


def selections(value):
    """Normalize selections; PostgreSQL validates conflicting choices."""
    if isinstance(value, (list, tuple)):
        parts = value
    else:
        text = normalize_text(value)
        parts = [] if text is None else text.split(",")
    result = []
    for part in parts:
        label = normalize_text(part)
        if label is not None and label.lower() not in result:
            result.append(label.lower())
    return result


def prepare_observation(row):
    """Convert the mapped fields to Python values suitable for bound SQL parameters."""
    source = {field: normalize_text(row.get(field)) for field in IMPORT_CONFIG.string_columns}
    metadata = {
        "epicollect_uuid": required_text(row.get("ec5_uuid"), "ec5_uuid"),
        "epicollect_created_at": eastern_date(row.get("created_at"), "created_at"),
        "epicollect_uploaded_at": eastern_date(row.get("uploaded_at"), "uploaded_at"),
        "volunteer_email": required_text(row.get("created_by"), "created_by"),
        "date": observed_date(row.get("date_observed")),
        "note": source["final_comments"],
    }
    tree = {field: source[field] for field in TREE_TEXT_FIELDS}
    tree["tree_town"] = required_text(tree["tree_town"], "tree_town")
    tree["tree_state"] = required_text(tree["tree_state"], "tree_state")
    for field in TREE_BOOLEAN_FIELDS:
        tree[field] = optional_boolean(row.get(field), field)
    tree.update(gps_values(row.get("gps_location")))
    if (tree["longitude"] is None) != (tree["latitude"] is None):
        raise ValueError("Longitude and latitude must be supplied together")
    if tree["longitude"] is None and tree["accuracy_gps_location"] is not None:
        raise ValueError("GPS accuracy requires coordinates")
    tree["num_trees_nearby"] = optional_number(
        row.get("num_trees_nearby"), "num_trees_nearby", integer=True, minimum=0,
    )

    health = {
        "health": required_text(source["health"], "health"),
        "nuts_present": required_text(source["nuts_present"], "nuts_present"),
        "live_crown_ratio": optional_number(row.get("live_crown_ratio"), "live_crown_ratio",
                                            integer=True, minimum=0, maximum=100),
        "height_in_inches": optional_number(row.get("height"), "height", integer=True, minimum=0),
        "diameter_in_inches": optional_number(row.get("diameter"), "diameter", integer=True, minimum=0),
    }
    if health["diameter_in_inches"] is None:
        circumference = optional_number(row.get("circumference"), "circumference", integer=True, minimum=0)
        if circumference is not None:
            health["diameter_in_inches"] = round(circumference / math.pi)
    for field in HEALTH_BOOLEAN_FIELDS:
        health[field] = optional_boolean(row.get(field), field)

    categories = {kind: selections(row.get(field))
                  for field, kind in JOIN_FIELDS}
    photos = list(dict.fromkeys(filename for filename in (source["photo_1"], source["photo_2"])
                                if filename is not None))
    return metadata, tree, health, categories, photos, source["cc_tree_id"]


def call_sql_function(cursor, function_name, **parameters):
    """Pass named parameters as bound values. Only fixed code-defined names are used."""
    arguments = sql.SQL(", ").join(
        sql.SQL("{} => {}").format(sql.Identifier("p_" + name), sql.Placeholder())
        for name in parameters
    )
    query = sql.SQL("SELECT public.{}({})").format(sql.Identifier(function_name), arguments)
    cursor.execute(query, tuple(parameters.values()))
    return cursor.fetchone()[0]


def import_observation(cursor, row):
    """Import a complete observation. The caller owns its database transaction."""
    uuid = required_text(row.get("ec5_uuid"), "ec5_uuid")
    # Serialize replays of the same UUID, including simultaneous manual/nightly runs.
    cursor.execute("SELECT pg_advisory_xact_lock(hashtextextended(%s, 0))", ("chase:" + uuid,))
    cursor.execute("SELECT 1 FROM public.cc_tree_health_assessment WHERE epicollect_uuid = %s", (uuid,))
    if cursor.fetchone() is not None:
        return "duplicate", None, 0

    metadata, tree, health, categories, photos, cc_tree_id = prepare_observation(row)
    # Serialize tree resolution/insertion among Chestnut Chasers import runs so two
    # observations without identifiers cannot concurrently create the same tree.
    cursor.execute("SELECT pg_advisory_xact_lock(hashtextextended(%s, 0))", ("chase:tree-resolution",))
    tree_id = call_sql_function(
        cursor, "camtrees_cc_tree_exists", cc_tree_id=cc_tree_id,
        tacf_tree_id=tree["tacf_tree_id"], treesnap_tree_id=tree["treesnap_tree_id"],
        longitude=tree["longitude"], latitude=tree["latitude"],
        match_tolerance=CC_TREE_MATCH_TOLERANCE_METERS,
    )
    if tree_id is None:
        tree_id = call_sql_function(cursor, "camtrees_add_cc_tree", **metadata, **tree)
        action = "inserted"
    else:
        call_sql_function(cursor, "camtrees_update_cc_tree", id=tree_id, **tree)
        action = "updated"

    assessment_id = call_sql_function(
        cursor, "camtrees_add_cc_tree_health_assessment", cc_tree_id=tree_id,
        **metadata, **health,
    )
    for kind, choices in categories.items():
        for choice in choices:
            call_sql_function(cursor, "camtrees_add_cc_tree_" + kind,
                              health_assessment_id=assessment_id, **{kind: choice})
    for filename in photos:
        call_sql_function(cursor, "camtrees_add_cc_tree_photo", cc_tree_id=tree_id,
                          filename=filename, **metadata)
    return action, tree_id, len(photos)


def epicollect_process_data(df):
    """Process independently committed observations and report rejected records."""
    if not DB_HOST_WRITE:
        raise RuntimeError("The writable CAMTREES database URL is required.")
    counts = {"inserted": 0, "updated": 0, "duplicate": 0, "test": 0, "rejected": 0}
    photos_added = 0
    with psycopg.connect(DB_HOST_WRITE, autocommit=True) as connection:
        for index, row in zip(df.index, df.to_dict("records")):
            uuid = "missing"
            try:
                uuid = normalize_text(row.get("ec5_uuid")) or "missing"
                print_with_separator_line(f"***** EpiCollect record {index}; UUID: {uuid}")
                mode = required_text(row.get("LIVE_or_TEST"), "LIVE_or_TEST").upper()
                if mode == "TEST":
                    counts["test"] += 1
                    print("***** Skipping TEST record.")
                    continue
                if mode != "LIVE":
                    raise ValueError("Unrecognized LIVE_or_TEST value")
                with connection.transaction():
                    with connection.cursor() as cursor:
                        action, tree_id, photos = import_observation(cursor, row)
                counts[action] += 1
                photos_added += photos
                if action == "duplicate":
                    print("***** Observation already imported; skipped.")
                else:
                    print(f"***** Tree {action}: database ID {tree_id}; assessment and {photos} photo(s) inserted.")
            except ValueError as error:
                counts["rejected"] += 1
                print(f"***** ERROR ***** UUID {uuid}: {error}; record skipped.")
            except psycopg.Error as error:
                # Expected data and lookup errors can be corrected in EpiCollect.
                # Database outages, missing functions and other infrastructure failures
                # must stop the run so the shared runner preserves the checkpoint.
                if not error.sqlstate or not error.sqlstate.startswith(("22", "23", "P0001", "P0002", "P0003")):
                    raise
                counts["rejected"] += 1
                # Do not print PostgreSQL DETAIL/CONTEXT, which may contain contact data.
                message = error.diag.message_primary or "Database rejected observation"
                print(f"***** ERROR ***** UUID {uuid}: {message}; record skipped.")

    print_with_separator_line("Chestnut Chasers import summary")
    print(f"New trees: {counts['inserted']}")
    print(f"Existing trees: {counts['updated']}")
    print(f"Assessments inserted: {counts['inserted'] + counts['updated']}")
    print(f"Photos inserted: {photos_added}")
    print(f"Duplicate observations: {counts['duplicate']}")
    print(f"TEST records skipped: {counts['test']}")
    print(f"Rejected records: {counts['rejected']}")


if __name__ == "__main__":
    run_epicollect_import(
        config=IMPORT_CONFIG,
        process_dataframe=epicollect_process_data,
        testing=KR_TESTING,
    )
