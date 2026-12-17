# Part 1 — Python foundations

This is an AI-authored worked reference using the synthetic Trending YouTube Video Statistics dataset supplied for TrendPulse. Install the packages in `requirements.txt`, then open `Part_1.ipynb` with this folder as the working directory and run all cells in order. A fresh run reads only `data/` and sets the seed to 42.

## Data and rules

The loader reads text and verifies the key columns. The US, GB, and IN files contain 16,080, 15,075, and 15,075 rows, for 46,230 total. The category file supplies 17 names. Dates use year, day, month and ISO UTC publication timestamps. Counts such as `2155.0` are accepted only when they represent nonnegative integers. Parse failures stay missing so an unavailable count is distinct from a true zero. There were 12 missing likes and 36 missing comment counts.

A video is Unrated when ratings are disabled or core metrics are missing. Zero views or reactions give Low Engagement. A like share below 70% gives Divisive. At least one million views, a like share of 90% or more, and open comments qualify as Viral Hit. At least 100,000 views and an 85% like share qualify as Steady Performer. The remaining records are Low Engagement. For example, 1,200,000 views with 900 likes and 100 dislikes gives a 90% like share. With both flags false, the result is Viral Hit. The counts were 556 Unrated, 840 Divisive, 8,654 Viral Hit, 26,319 Steady Performer, and 9,861 Low Engagement.

The mutable list keeps records in input order, and its dictionaries let fields be read by name. Tuples capture fixed examples, sets measure country overlap, and a mutable nested dictionary counts categories inside each country. A dictionary counter groups channel names, and slicing selects the first 15 after sorting. The counting function consolidates the repeated increment logic. The scope example reads the outer seed from inside the function and shows that its local result is unavailable at the top level.
## Input row count check

The notebook loaded 16,080 records from the US file, 15,075 from the GB file, and 15,075 from the IN file. That gives 46,230 trending records before cleaning. A video can appear on several dates or in several countries, so this total counts appearances on the trending lists.
