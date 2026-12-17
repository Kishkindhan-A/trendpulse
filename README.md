# TrendPulse

TrendPulse explores what appeared on YouTube's trending lists in the US, Great Britain, and India. The project uses the synthetic Trending YouTube Video Statistics dataset supplied by the assessment program, covering November 2017 to February 2018.

## Project parts

1. [Python foundations](part1_python_foundations/) — Load the country files, check input counts, and classify engagement using simple rules.
2. [NumPy and Pandas](part2_numpy_pandas/) — Clean and combine the records, calculate engagement scores, and summarise views by category and country.
3. [Visualisation and exploratory analysis](part3_visualization_eda/) — Use static and interactive charts to compare viewing patterns and how long videos appear on trending lists.
4. [SQL and spreadsheet analysis](part4_sql_spreadsheet/) — Query the cleaned data in MySQL and check the results against the Excel workbook.

## Main findings

The cleaned dataset contains **45,908 trending appearances** from **14,688 distinct videos**. Entertainment and Music had the most appearances, with **12,244** and **10,286**, respectively. Among videos with a full seven-day observation window, **15.3%** were listed on day 7 in Great Britain, **11.6%** in the US, and **6.1%** in India. The Excel PivotTable matched MySQL across all **51 category-and-country averages**.

The dataset covers a fixed period and includes only videos that appeared on a trending list. The results describe this synthetic snapshot.

## AI assistance

I used Codex to develop and test the worked reference, including the notebooks, charts, SQL queries, Excel workbook, and README drafts.
