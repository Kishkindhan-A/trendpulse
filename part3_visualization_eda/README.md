# Part 3 — Visualisation and exploratory analysis

This AI-authored worked reference uses the supplied synthetic Trending YouTube Video Statistics snapshot. Install the packages in `requirements.txt` and run `Part_3.ipynb` from this folder. The notebook reads its own CSVs in `data/`. It excludes removed videos and repeated video/date/country keys, preserves missing counts, and left-joins category names. The final profile contains 45,908 rows across 19 fields. Likes, comment count and description are missing in 0.03%, 0.08% and 3.51% of rows.

## Charts

| Chart | Interpretation and chart choice |
| --- | --- |
| [Category counts](charts/categories.png) | Entertainment leads with 12,244 records and Music follows with 10,286. Their combined volume accounts for about half of the observations. A bar chart makes these discrete category counts easy to compare. |
| [Log views](charts/views.png) | Raw views have a very long right tail. The log scale spreads the dense low-count region across more of the axis. A histogram shows where observations concentrate. |
| [Views and likes](charts/likes.png) | The 4,000-row sample shows likes generally rising with views. Dispersion widens among high-view records. A scatter plot shows both the relationship and the variation around it. |
| [Average views over time](charts/daily.png) | Mean views change across the snapshot even though the lists normally contain similar numbers of records each day. Large peaks can move the daily mean. A line chart keeps the dates in order. |
| [Views by category](charts/box.png) | The category distributions overlap substantially. High-view examples occur above the typical range in multiple categories. Box plots show medians and spread on a common log scale. |
| [Interactive views and likes](charts/interactive_scatter.html) | The sample shows high reach in multiple categories. Hovering reveals the title behind a point that might otherwise look like a representative example. A scatter plot keeps both measurements numeric while colour identifies the category. |
| [Interactive country comparison](charts/interactive_country.html) | Average views vary within categories across countries. The chart groups bars so the same category can be compared across three countries. Hover details show the magnitude of the averages. |
| [Correlation heatmap](charts/correlation.png) | View counts correlate 0.921 with likes and 0.916 with comments, the two strongest pairs. Reach and reactions accumulate together, so correlation cannot establish that likes cause views. A heatmap puts the numeric relationships on one scale. |
| [Retention](charts/retention.png) | GB drops from 69.8% on day 2 to 15.3% on day 7, and IN falls from 57.9% to 6.1%. The difference is visible early and persists across the window. Lines make the decline and country differences easy to compare. |

The mean, median and mode of views were 1,180,232, 318,570 and 16,000. For likes they were 45,873, 10,213 and 0. Both means exceed their medians and modes, consistent with strong right skew. The IQR rule flags 5,073 view records and 5,255 like records. Keep these observations because high reach is part of the trend story, and show robust summaries alongside the mean.

## Funnel and retention

| Stage | Videos | Conversion from prior stage |
| --- | ---: | ---: |
| Ever trended | 14,688 | 100% |
| Above median peak views | 7,344 | 50.0% |
| Above 90th-percentile peak views | 1,469 | 20.0% |
| At least 1,000 peak comments | 1,440 | 98.0% |

The steepest percentage drop is the move from the median band into the top view decile, which the thresholds largely determine. Almost every video in that top group also crossed 1,000 comments in at least one observation. Peak views and peak comments can come from different appearances.

| Country | Day 2 | Day 3 | Day 5 | Day 7 |
| --- | ---: | ---: | ---: | ---: |
| GB | 69.8% | 50.2% | 27.2% | 15.3% |
| IN | 57.9% | 35.8% | 14.5% | 6.1% |
| US | 65.8% | 44.7% | 21.1% | 11.6% |

Only country-video pairs whose first day leaves six further calendar days in the country data enter this comparison. Each point measures presence on that exact day, allowing a video to return after a gap. The February cohort is only 66 country-video pairs and has just one day of observation. November and December each average a little over 3 distinct listed days, while January averages 2.88. The later cohort has more right censoring, which limits comparisons.

## Content briefing

Entertainment and Music dominate with 12,244 and 10,286 records. The median observed video appearance occurs three calendar days after publication. Day-2 presence is about 70% in GB, 66% in the US and 58% in IN. By day 7 those figures fall to about 15%, 12% and 6%, respectively, so a country-specific follow-up schedule makes more sense than a single benchmark. Views and reactions move together, but the data do not isolate what makes one video stay. This simulation includes videos that already trended and cannot estimate the chance that a new upload will make the list.
## Reading the retention curve

Day 1 is the first day a video appeared on a country's trending list. The calculation includes only videos whose first appearance leaves at least six more calendar days in that country's data. This gives every included video a chance to be observed on day 7. On day 7, 15.3% of videos in GB were on the list again, compared with 11.6% in the US and 6.1% in IN. A video can miss an earlier day and still count if it appears on day 7.
