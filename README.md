# GitHub Pages

This repository holds files required to build this CAMTREES Database Website.

All pages use Jekyll and the 'Just the Docs' Jekyll template except for the Database
Tables pages. Those use a 'nil' layout so the html table is as large as possible.

# CAMTREES public data pipeline

The public table pages fetch only static JSON files in `data/`. Those files are
refreshed nightly by GitHub Actions from the PostgreSQL views
`public_cam_trees`, `public_cam_tree_photos`, `public_cam_tree_tags`, `public_cam_sites`, `public_cam_orgs`,
`public_cam_hubs`, `public_cam_volunteers`, `public_site_visit`, and `public_sites_hubs`; browsers
never connect to Neon and never receive the database URL. `public_parent_trees` and `public_towns`
are exported through the same pipeline.

## Setup

1. In the repository’s GitHub Actions secrets, create `CAMTREES_READ_URL` with
   the read-replica Neon PostgreSQL connection URL and `CAMTREES_WRITE_URL`
   with the writable Neon connection URL. Also create `MAINT_CLIENT_SECRET`,
   `RAIN_CLIENT_SECRET`, `TAG_CLIENT_SECRET`, and `CHASE_CLIENT_SECRET` with the four EpiCollect API
   client secrets, plus `CAM_DECRYPTION_KEY` for protected exports. Do not add any of
   these values to site files or Jekyll configuration.
2. Ensure the database views exist with the columns expected by the export
   allow-list. The CAM Trees view begins with `site`, `tag_id`, `town`, `hub`,
   and `cam_org` in that order.
3. Enable GitHub Actions write permissions for the repository if they are not
   already allowed. Run **Export public CAMTREES data** once from the Actions
   tab to create the first populated JSON export.
4. Add the appropriate table include to a normal Just the Docs page, or use
   the included `cam-trees.md`, `cam-sites.md`, `cam-orgs.md`, `cam-hubs.md`,
   `cam-tree-photos.md`, `tree-tags.md`, `cam-volunteers.md`, or `site-visit.md` page. Each include loads data with
   Jekyll’s `relative_url` filter, so it supports a project-site base path.
   `parent-trees.md` is available for the Parent Trees table, and
   `sites-in-hubs.md` is available for Sites in Hubs, and `towns.md` for Towns.

The exporter has a small allow-list in `scripts/export_public_data.py`. Add a
new entry there for each future public view so additional datasets follow the
same private-export/public-JSON pattern.

For a local export, install `scripts/requirements-export.txt` and define
`CAMTREES_READ_URL` in either `.env` at the repository root or `scripts/.env`.
The exporter loads those files without replacing environment variables that
are already set. Both `.env` locations are excluded from Git. GitHub Actions
continues to supply `CAMTREES_READ_URL` from the repository secret.

The nightly export workflow also builds and deploys the Jekyll site in the same
workflow: GitHub does not start a second workflow from the data commit created
with its built-in `GITHUB_TOKEN`. The build installs the repository's Gemfile
dependencies using the committed lockfile, so the pinned Just the Docs theme and
the rest of the tested dependency set are available reproducibly.
The Pages build runs even when no exported data changes, allowing a manual run
to repair or repeat a previous failed deployment. Its GitHub-maintained action
versions target the current Node.js 24 Actions runtime.

Before exporting public data, the nightly workflow imports EpiCollect Tree TAG
data, imports EpiCollect tree-maintenance data, imports EpiCollect rain-event data,
imports EpiCollect Chestnut Chasers data, and fills missing tree elevations,
in that order. It explicitly selects the writable CAMTREES database for these
five programs. EpiCollect tokens are
requested only when the runner has no valid cached token; their temporary cache
is never committed or copied into the site.

The four EpiCollect RUN programs remain separate entry points with independent
GitHub Actions steps and logs. They share `scripts/epicollect_import_runner.py`,
which owns project configuration, date windows, token and download orchestration,
common DataFrame preparation, and successful-run checkpoint updates. Each RUN
program retains its own record validation and database-update logic. The runner
prints identifying start and finish banners in every log. If a same-day rerun
has already advanced a project's checkpoint through yesterday, it reports that
there are no completed dates to process and exits without contacting EpiCollect
or changing the checkpoint.

Each maintenance program writes a timestamped log. Because those logs can include
private EpiCollect record details, the workflow stores them as a downloadable
GitHub Actions artifact for 30 days instead of committing them to the public
repository. Logs are uploaded even when a maintenance step fails.

The CAM Trees export includes the site's `town`, `latest_fertilize_date`,
`longitude`, and `latitude` from `public_cam_trees`. The Map filtered trees
control uses those static JSON coordinates in the browser; it does not connect
to Neon. Its layer selector
offers OpenStreetMap Street and the USGS Satellite, Topographic, and Satellite
+ Labels base maps.

The CAM Sites export includes `town`, `hub`, `longitude`, and `latitude` from
`public_cam_sites`. Its displayed columns follow the view order beginning with
Site, Town, Hub, Organization Code, and Organization. The Map filtered sites
control uses the same map component and base-map choices, while displaying
the Site name, Town, Hub, Organization code, and Organization in each marker
popup.

The CAM Sites table renders `site_url` without a column filter as a Visit
Website link that opens in a new tab. Only `http:` and `https:` addresses are
made clickable.

The CAM Tree Photos table exports `public_cam_tree_photos`. Site uses the
searchable selection dialog; Tag Photo uses a populated multi-select dropdown;
and Tag ID and Date use text filters. Photo URL has no column filter and is
displayed as a View Tree Photo link that opens in a new
tab. Visitors must already be signed in to EpiCollect in that browser to see
the protected media; otherwise EpiCollect displays an authorization error.

The CAM Tree TAGs table exports `public_cam_tree_tags`. TAG-ID and Created By are
the two frozen data columns. Created By uses the compact populated multi-select;
Mother Tree and Father Tree use searchable selection dialogs; and the remaining
columns use text filters. The table supports printing and CSV export but does
not provide map or column-chooser actions.

CAM Trees map markers are color-coded by `latest_health`: Good is green,
Dormant is blue, Poor is yellow, and Dead is red. Unrecognized health values
are gray. Markers are drawn in that order so Dead markers remain above the
other overlapping markers. The map displays a Tree Health legend generated
from the same marker configuration.

Every public table can download all currently filtered records as a UTF-8 CSV
file in the table's current sort order. CSV exports contain the configured data
columns but not the View Record action column.

CAM Trees provides a Choose columns dialog. All columns begin visible; View
Record, Site, and Tag ID cannot be hidden. Hiding a column clears its active
filter and sort and removes it from the displayed table, printed table, global
search, and CSV export. Hidden fields remain in the in-memory records used by
maps and Record Details, so Latest Health, Nuts Present, Latitude, and Longitude
may safely be hidden without disabling mapping.

Table headings support ordered multi-column sorting. Each newly clicked heading
becomes the primary key while earlier selections remain lower-priority
tie-breakers, allowing users to click the secondary key first and primary key
last. Direction arrows include priority numbers, and missing values remain below
populated values in both ascending and descending order.

The CAM Trees map opens with Tree Health coloring. Its in-map Color pins by
control can switch to Nuts Present coloring; that theme maps only trees whose
`nuts_present` value is `some` or `many`. Switching themes does not change the
table's active searches or column filters.

Selected CAM Trees columns use checkbox multi-filters populated from the unique
values in the downloaded JSON. Selected values use OR logic within one column
and remain combined with all other column filters. Boolean values such as Wire
Fence are displayed as Yes and No. Map legends show only the marker categories
actually plotted after filtering and coordinate checks.

Columns with many choices use the searchable selection-dialog variant. This
includes Site, Hub, CAM Organization, Planted By, Primary Caretaker, Mother
Tree, and Father Tree in CAM Trees, plus Site in the Site Visit table.

The CAM Trees and CAM Sites maps load `data/hub-areas.geojson` as a Hub Areas
overlay in the Leaflet layer control. It opens enabled on CAM Sites and disabled
on CAM Trees, and is drawn beneath the record markers without tooltips or
popups. Its center points are interior polygon centers shown as small black
triangles with permanent Hub-name labels. The overlay contains 19 adjoining,
non-overlapping Hub boundaries with one merged Warren area; the Coastal Downeast
no-grow zone is intentionally excluded.

CAM Sites records are shown with square map pins filled with `#f000e0`. This
table-specific marker setting does not affect CAM Trees or CAM Hubs markers.

Every interactive map includes a location button beneath the zoom controls.
It requests browser location permission when clicked, centers the map on the
reported position, and draws a blue location marker with an accuracy circle.

The CAM Hubs export includes `longitude` and `latitude`. Its Map filtered hubs
control always shows filtered Hubs as clickable black triangles with permanent
Hub-name labels and Captain and Lieutenant details. The Hub Areas checkbox
controls only the green boundary outlines and starts enabled. The Trees and
Sites maps open with Hub Areas disabled and enabled, respectively.

## Shared-key encrypted exports

`database-tables/cam-volunteers.md` displays `public_cam_volunteers`. Last Name,
Volunteer, Email, Cell Phone, Work Phone, and Home Phone remain encrypted until
the shared key is supplied in the page. Every column has a text filter except
Status, whose multi-select choices are populated from the exported records.
There is no map action because this view has no coordinates.
The nightly Action reads the `CAM_DECRYPTION_KEY` secret only during export;
the secret is not embedded in the site or JSON. A visitor must receive and enter
the same key separately to unlock protected columns in that browser tab.

Protected exports are opt-in. For a future table, add an export entry with its
view, `columns`, `encrypted_columns`, `encryption_key_env`, output, and sort
order in `scripts/export_public_data.py`; provide the named secret to the Action;
mark the same columns `"encrypted":true` in the table include; and add the new
JSON path to the Action's staged export list. The shared JavaScript handles the
unlock/lock controls, red locked headings/cells, short `Encrypted…` placeholders,
and black unlocked values. While locked, protected columns cannot be searched,
filtered, sorted, or downloaded in CSV; after unlocking they behave normally.

Chestnut Chaser Trees uses `public_cc_trees` and exports `data/cc_trees.json`.
Create the Neon view from the reviewed SQL and configure a separate GitHub
secret named `CHASE_DECRYPTION_KEY` before deploying the updated nightly
workflow. For local exports, set that variable in `.env`. Both the original
volunteer and latest assessment volunteer contact fields, plus the eight
owner and alternate contact fields, use the shared encryption format with
this separate key. Coordinates and other unprotected columns are public.
The table shares the CAM Trees map themes, column chooser, record details,
printing and CSV export, and freezes View Record and CC Tree ID.

Encryption uses a fresh salt for each export, PBKDF2-SHA-256 to derive an
AES-256-GCM key, and a fresh nonce for each non-NULL protected cell. Choose a
long, randomly generated secret and deliver it to users out of band. The key
is not saved by our code in browser storage. Anyone who knows a key can decrypt
exports made with that key, including older versions in Git history. This shared-key
scheme is a scraping deterrent, not per-user authorization.

## New data request forms

Pages under `new-data-requests/` use the shared `_includes/data_request_form.html`
renderer. Form sections and fields are defined in `_data/request_forms.yml`, so a
new request page needs only a new YAML definition and a short Markdown page that
passes that definition to the include. The renderer supports standard HTML input
types, text areas, and select lists, and supplies the shared endpoint, required-
field display, disabled setup state, and spam honeypot automatically.

The common Requested By section is defined once in
`_data/request_form_sections.yml`. A form appends it by setting
`include_requested_by: true`; its server-side counterpart is the shared
`REQUESTOR_FIELDS` list in `Code.gs`.

Every form sends a hidden `request_type` value. The Google Apps Script endpoint
should use that value to select the correct validation rules, email subject, and
message layout as more request types are added. Configure the deployed endpoint
once with `google_apps_script_web_app_url` in `_config.yml`. The deployable
server-side source and setup instructions are maintained in
`google-apps-script/data-request-handler/`.
