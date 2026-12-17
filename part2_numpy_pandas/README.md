# Part 2 — NumPy and Pandas

This AI-authored worked reference uses the synthetic TrendPulse snapshot. Install the packages in `requirements.txt` and run `Part_2.ipynb` from this folder. It reads only the included `data/` files.

## Cleaning and decisions

Stack the three country files and retain the country label. Parse the compact trending date and UTC publication time. Read count fields as numeric and preserve missing or invalid reactions so incomplete records have an unavailable composite score. Fill blank titles and channels with explicit labels and leave unused missing descriptions alone. Remove the 92 removed or errored rows and the 230 repeated video/date/country keys, keeping the first copy. The 45,908 remaining rows survive the many-to-one left category merge. Unmatched category labels become Unknown.

Assign 30% weight to normalized views, 40% to likes and 30% to comments. The like weight emphasizes an affirmative reaction, and the other components capture exposure and conversation. This is an illustrative comparison and has no learned weights. Use an unavailable value for ratios when the denominator is zero. A logarithm reduces the visual dominance of a few very large view counts. The top engagement mask uses the 90th percentile and includes ties. Array shares divide each daily count by its date total, and relative counts divide each country by its average.

Publication hour and weekday use UTC. Time to trend is calendar days between publication and appearance. The lifespan counts distinct listed dates within country. Channel totals sum the peak views of each distinct video so the same cumulative count is not summed across appearances. The notebook prints counts alongside averages and displays the actual filtered rows.
## Cleaning validation

The three country files contained 46,230 rows. Cleaning removed 92 records marked as removed or errored and 230 duplicate appearances, leaving 45,908 rows. An appearance is identified by the video ID, trending date, and country. The category join kept all 45,908 rows.
