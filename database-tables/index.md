---
title: Database Tables
layout: default
nav_order: 2
---

# {{ page.title }}

The database tables in this section are now in *live production* mode. Tables are
refreshed each morning, usually between the hours of 3 and 6am. 

### Available Tables

- <a href="https://camtrees.github.io/database-tables/cam-hubs.html">**CAM Hubs**</a> – Hubs with their Captain and Lieutenant
- <a href="https://camtrees.github.io/database-tables/cam-orgs.html">**CAM Orgs**</a> – CAM Organizations with the Contact person for each
- <a href="https://camtrees.github.io/database-tables/cam-sites.html">**CAM Sites**</a> – Site info where trees have been planted
- <a href="https://camtrees.github.io/database-tables/cam-trees.html">**CAM Trees**</a> – Master list of all trees planted by CAM
- <a href="{{ '/database-tables/cam-tree-photos.html' | relative_url }}">**CAM Tree Photos**</a> – Links to tree photographs stored in EpiCollect
- <a href="{{ '/database-tables/cam-tree-health-assessments.html' | relative_url }}">**CAM Tree Health Assessments**</a> – Complete history of individual CAM tree health observations
- <a href="{{ '/database-tables/tree-tags.html' | relative_url }}">**CAM Tree TAGs**</a> – Created tree tags and their parent-tree information
- <a href="{{ '/database-tables/cam-volunteers.html' | relative_url }}">**CAM Volunteers**</a> – Volunteer roles, locations, and protected contact information
- <a href="{{ '/database-tables/chestnut-chaser-trees.html' | relative_url }}">**Chestnut Chaser Trees**</a> – Observed trees, latest health assessments, and protected contact information
- <a href="{{ '/database-tables/chestnut-chaser-tree-photos.html' | relative_url }}">**Chestnut Chaser Tree Photos**</a> – Links to tree photographs stored in EpiCollect
- <a href="{{ '/database-tables/chestnut-chaser-tree-health-assessments.html' | relative_url }}">**Chestnut Chaser Tree Health Assessments**</a> – Complete history of individual health observations
- <a href="https://camtrees.github.io/database-tables/parent-trees.html">**Parent Trees**</a> – Trees used as Mother and Father trees
- <a href="https://camtrees.github.io/database-tables/site-visit.html">**Site Visit**</a> – A subset of the columns in the CAM Trees table useful to print and
carry with you on a site visit
- <a href="https://camtrees.github.io/database-tables/sites-in-hubs.html">**Sites in Hubs**</a> – To which Hub each of the Sites 'belongs'
- <a href="{{ '/database-tables/towns.html' | relative_url }}">**Towns**</a> – Town locations and geographic Hub assignments

Within each table, you can:

- Use the **"Search all ..."** box to filter records across all fields.
- Use the **"Filter ..."** box under a column heading to further narrow results. Some
columns provide an **All** dropdown populated from the table data; open it to select one
or more exact values. Filters from multiple columns work together.
- Click a **Column Heading** to make it the primary ascending sort; click that heading
again to sort it in descending order. Blank values always appear after populated values.
- To sort by multiple columns, click the least important column first and the most
important column last. For example, click **Site** and then **Hub** to sort primarily by
Hub and secondarily by Site. The number beside each sort arrow shows its priority, with
1 being the primary sort.
- **Refresh the webpage** to clear all filters and search terms.

You can also:
- On the CAM Trees, Chestnut Chaser Trees, CAM Volunteers, and Towns tables, click **"Choose columns"** to hide optional columns. Their identifying columns and View Record always remain visible. Hidden columns are also omitted from
printed tables and CSV exports, but remain available to maps and Record Details.
- Click the **"Print filtered ..."** button to print the table records. Most tables will print
best using landscape mode.
- Click the **"Export as CSV"** button to export the table as a CSV file. Once downloaded you
can import the CSV file into MS Excel to create professional looking charts. Or you might
import the CSV file into the R application to perform statistical analysis.
- Click the **"Map filtered ..."** button on the CAM Hubs, CAM Sites, CAM Trees, Chestnut Chaser Trees, CAM Volunteers, and Towns tables
to open a pop-up window showing records on a street, satellite, or topographic map.
Each map has clickable controls:
	- The "plus and minus icons" in the upper left will zoom the map in and out.
	- The "target" control, also in the upper left, will center the map on your location.
	  Make sure you "allow" the web page access to your location when asked.
	- The "layers" icon in the upper right will allow you to select the type of map: Street,
	  Satellite, Topographic, or Satellite + Labels.
	- The "Hub Areas" checkbox within the "layers" icon will toggle on/off the hub boundaries.
	- On the CAM Trees and Chestnut Chaser Trees maps there is a "Color pins by" control in the lower left of
	  the map. You can select to either color pins by the "Tree Health" or by the "Nuts
	  Present" column for each tree. Selecting either option will zoom in the map as
	  far as possible to show all the appropriate trees based upon the selection.
	  Selecting "Nuts Present" will hide all trees except those that have either "some"
	  or "many" nuts.
	- Note: Both tree maps have what looks like a control in the lower right of the map.
	  This is **not a control!** Rather, it is a legend showing what the pin colors on the
	  map represent.
	- You can click each pin on the map and a small popup window will appear showing just
	  a couple of identifying columns for the pin. Within that small popup will be a "View
	  full record" button. Clicking that will bring up another popup window within the map
	  showing all the columns for that particular pin clicked. It will make immediate
	  sense once you give it a try.
	- To pan the map North, South, East, or West, click-and-drag the map.

Tables will show 1000 records per page. All tables currently have fewer than 500 records;
so only one page for now.


{: .note }
For security, this website will never connect directly to the CAMTREES Database. Rather, a
secure Python script regenerates the necessary tables each morning (usually before 7am).
