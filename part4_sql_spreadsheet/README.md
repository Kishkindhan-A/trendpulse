# Part 4 — SQL and spreadsheet analysis

AI-authored worked reference using the supplied synthetic Trending YouTube Video Statistics dataset. In MySQL Workbench, run `schema.sql` first, followed by `load.sql`, then select the newly created `trendpulse_worked_reference` schema and run `queries.sql`. The recorded queries were verified using the MySQL 9.7.4 command-line client and server. The scripts also use MySQL 8-compatible constructs. Workbook calculations were checked separately.

The CSVs are cleaned exports bundled in `data/`. Drop removed or errored rows and repeated country/video/date keys. Keep the first chronological metadata row per video. Retain the category lookup separately and give every list appearance a stable record ID. Primary and foreign keys keep the three grains distinct, and the unique constraint prevents duplicate appearances. The provided insert statements contain those same CSV values. The counts are 17 categories, 14,688 videos, and 45,908 trending records.

The inner join shows only observations that match both video and category. The left join starts with all configured categories, including those without a video. The right join keeps all video IDs while counting only India appearances, so videos without an India appearance can be identified.

## Workbook setup

- The native `AverageViews` PivotTable uses **Category** for rows, **Country** for columns and **Average of Views** for values. It reads the complete Records table.
- The Lookup sheet maps category IDs in column E to names. The formula in F6 is `=VLOOKUP(E6,$B$6:$C$22,2,FALSE)`, filled through F22.
- Summary C6 uses `=COUNTIF(Records!$D$6:$D$45913,"GB")`. C7 and C8 use IN and US, respectively. C9 uses `=SUM(RecordViews)` and C10 uses `=AVERAGE(RecordViews)`.
- The Records table has filter dropdowns and is sorted by views descending, with record ID ascending for ties.
- The Views column has a native top-10-percent conditional formatting rule across F6:F45913.
- The workbook-level range `RecordViews` refers to `Records!$F$6:$F$45913` and supplies the two headline view formulas.

| Check | MySQL | Workbook |
| --- | ---: | ---: |
| US record count | 15,968 | 15,968 |
| Total views | 54,182,088,707 | 54,182,088,707 |
| Average views per record | 1,180,231.9575 | 1,180,231.9575 |

## Queries and recorded output

### Inventory

```sql
SELECT 'categories' AS table_name, COUNT(*) AS n FROM categories
UNION ALL SELECT 'videos',COUNT(*) FROM videos
UNION ALL SELECT 'trending_records',COUNT(*) FROM trending_records;
```

```text
table_name | n
categories | 17
videos | 14688
trending_records | 45908
```

### Most viewed US records

```sql
SELECT video_id,trending_date,views AS view_count
FROM trending_records WHERE country='US' ORDER BY view_count DESC,record_id LIMIT 10;
```

```text
video_id | trending_date | view_count
HPG-bd_JLxn | 2018-01-11 | 129229245
yd4LMLxXzWE | 2018-01-06 | 119711498
HPG-bd_JLxn | 2018-01-10 | 109129467
Nc1MUQvmyWO | 2017-12-18 | 97553795
yd4LMLxXzWE | 2018-01-05 | 97342335
HPG-bd_JLxn | 2018-01-09 | 90679797
Nc1MUQvmyWO | 2017-12-17 | 83611280
h5eHGd1GiiS | 2017-12-11 | 82623566
yd4LMLxXzWE | 2018-01-04 | 80368655
HPG-bd_JLxn | 2018-01-08 | 70261074
```

### Distinct countries

```sql
SELECT DISTINCT country FROM trending_records ORDER BY country;
```

```text
country
GB
IN
US
```

### Average views by country

```sql
SELECT country,COUNT(*) AS n,SUM(views) AS total_views,ROUND(AVG(views),4) AS average_views
FROM trending_records GROUP BY country ORDER BY country;
```

```text
country | n | total_views | average_views
GB | 14970 | 23711862022 | 1583958.7189
IN | 14970 | 14269664086 | 953217.3738
US | 15968 | 16200562599 | 1014564.2910
```

### Frequently trending channels

```sql
SELECT channel_title,COUNT(*) AS videos FROM videos
GROUP BY channel_title HAVING COUNT(*)>=5 ORDER BY videos DESC,channel_title LIMIT 12;
```

```text
channel_title | videos
UltimateUnboxing65 | 522
QuietChallenge75 | 466
OfficialReview41 | 457
InsaneReaction46 | 321
Brand NewChallenge45 | 302
UltimateSpeech20 | 292
CrazyTrailer91 | 283
WildHighlights7 | 245
UltimateVlog96 | 233
SurprisingChallenge82 | 216
CrazyRecipe67 | 202
Brand NewSecret51 | 188
```

### Matched video and category

```sql
SELECT r.country,v.title,c.category_name,r.views FROM trending_records r
INNER JOIN videos v ON v.video_id=r.video_id INNER JOIN categories c ON c.category_id=v.category_id
ORDER BY r.views DESC,r.record_id LIMIT 8;
```

```text
country | title | category_name | views
GB | Lena Ortiz - Monsoon (Live) | Music | 360760164
GB | The Hollow Pines - Phones (Official Video) WATCH | Music | 343297002
GB | Lena Ortiz - Monsoon (Live) | Music | 286714357
GB | The Hollow Pines - Phones (Official Video) WATCH | Music | 282812154
GB | Rook & Vale - Phones (Official Video) WATCH | Music | 255362869
GB | Lena Ortiz - Monsoon (Live) | Music | 236275528
GB | The Hollow Pines - Phones (Official Video) WATCH | Music | 230704137
GB | Lena Ortiz - Monsoon (Live) | Music | 210747294
```

### Categories with no video

```sql
SELECT c.category_name FROM categories c LEFT JOIN videos v ON v.category_id=c.category_id
WHERE v.video_id IS NULL ORDER BY c.category_name;
```

```text
category_name
Movies
Nonprofits & Activism
Shows
```

### Country coverage through a right join

```sql
SELECT v.video_id,v.title,COUNT(r.record_id) AS india_appearances
FROM trending_records r RIGHT JOIN videos v ON v.video_id=r.video_id AND r.country='IN'
GROUP BY v.video_id,v.title ORDER BY india_appearances,v.video_id LIMIT 8;
```

```text
video_id | title | india_appearances
--UQXlrk5E0 | Insane Budget Interview | 0
--j83Wp5WrQ | Ultimate Cricket Tutorial | 0
--pb5oKkYrH | Mira Solis - Robots (Lyric Video) | 0
-0dHuLKRPYS | Epic Bangalore Challenge | 0
-13iTcoyyzU | Official Election Secret!! | 0
-1B196P9MCk | Surprising Festival Challenge LEAKED!! | 0
-1VjLKhzB3I | Final Chess Reaction FULL | 0
-1aX3Wk1cJx | Shocking Football Interview OFFICIAL?! | 0
```

### Average views by category and country

```sql
SELECT c.category_name,r.country,COUNT(*) AS n,ROUND(AVG(r.views),4) AS average_views
FROM trending_records r INNER JOIN videos v ON v.video_id=r.video_id
INNER JOIN categories c ON c.category_id=v.category_id
GROUP BY c.category_name,r.country ORDER BY c.category_name,r.country;
```

```text
category_name | country | n | average_views
Autos & Vehicles | GB | 345 | 222282.4435
Autos & Vehicles | IN | 259 | 329029.2046
Autos & Vehicles | US | 403 | 297132.7891
Comedy | GB | 935 | 505532.5529
Comedy | IN | 958 | 721860.4426
Comedy | US | 1358 | 585808.4352
Education | GB | 467 | 257606.4604
Education | IN | 617 | 490151.1977
Education | US | 559 | 310392.8515
Entertainment | GB | 2821 | 818039.6714
Entertainment | IN | 5081 | 966237.3580
Entertainment | US | 4342 | 881301.9977
Film & Animation | GB | 708 | 799987.2966
Film & Animation | IN | 766 | 552890.8486
Film & Animation | US | 816 | 411307.1042
Gaming | GB | 602 | 495207.3738
Gaming | IN | 654 | 578938.7355
Gaming | US | 799 | 464045.9662
Howto & Style | GB | 584 | 218784.8955
Howto & Style | IN | 529 | 371884.7902
Howto & Style | US | 706 | 314356.8499
Music | GB | 4978 | 3729081.1055
Music | IN | 2279 | 2451013.2830
Music | US | 3029 | 2870470.5292
News & Politics | GB | 533 | 233975.9193
News & Politics | IN | 1136 | 346217.2157
News & Politics | US | 751 | 225067.6312
People & Blogs | GB | 1289 | 438970.8107
People & Blogs | IN | 1092 | 561789.4661
People & Blogs | US | 1416 | 646616.6857
Pets & Animals | GB | 308 | 273563.9708
Pets & Animals | IN | 285 | 386280.8000
Pets & Animals | US | 318 | 390569.4057
Science & Technology | GB | 469 | 332916.9318
Science & Technology | IN | 541 | 395585.8780
Science & Technology | US | 548 | 338091.4635
Sports | GB | 675 | 282999.8785
Sports | IN | 583 | 535206.3928
Sports | US | 661 | 326692.3343
Travel & Events | GB | 256 | 222282.5898
Travel & Events | IN | 190 | 281037.3421
Travel & Events | US | 262 | 198942.8053
```

### Overall headline controls

```sql
SELECT COUNT(*) AS n,SUM(views) AS total_views,ROUND(AVG(views),4) AS average_views FROM trending_records;
```

```text
n | total_views | average_views
45908 | 54182088707 | 1180231.9575
```
## Checking the PivotTable against SQL

The PivotTable groups trending records by category and country and calculates the average views per record. I compared all 51 category-and-country averages with the MySQL query, and they agreed to four decimal places. The workbook's US record count also matched SQL at 15,968.
