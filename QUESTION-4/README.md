
# TrendPulse – SQL and Spreadsheet Analysis

## 1. Project Overview

TrendPulse analyses a synthetic YouTube-style trending dataset using Python, Pandas, MySQL and Excel.

## 2. Tools Used

- Python and Google Colab
- Pandas and NumPy
- MySQL 8.0 and MySQL Workbench
- Microsoft Excel
- OpenPyXL

## 3. Folder Structure

- data/categories.csv
- data/videos.csv
- data/trending_records.csv
- analysis.sql
- workbook.xlsx
- Q4_Part4.ipynb
- requirements.txt

## 4. Data Preparation

The original US, GB and IN datasets were combined.

Cleaning operations:
1. Removed duplicate video-country-date records.
2. Removed video error or removed records.
3. Converted numeric columns.
4. Handled missing numeric values using median imputation.
5. Converted date columns.
6. Validated category and video references.

Three CSV tables were created:

| Table | Description |
|---|---|
| categories | Category IDs and names |
| videos | One row per unique video |
| trending_records | Video-country-date trending records |

## 5. Database Schema

Database: trendpulse_db

### Categories
- category_id – Primary Key
- category_name

### Videos
- video_id – Primary Key
- title
- channel_title
- category_id – Foreign Key
- publish_time

### Trending Records
- record_id – Primary Key
- video_id – Foreign Key
- country
- trending_date
- views
- likes
- dislikes
- comment_count

One category can have many videos.
One video can have many trending records.

## 6. Running the SQL File

1. Open MySQL Workbench.
2. Connect to MySQL.
3. Open analysis.sql.
4. Execute the database and table creation statements.
5. Import categories.csv.
6. Import videos.csv.
7. Import trending_records.csv.
8. Execute the row-count query and all eight analysis queries.

Import the CSV files into the existing tables.

## 7. SQL Analysis

All eight SQL queries are stored in analysis.sql.

### Query 1 – SELECT and WHERE
Filters Indian trending records with more than 1,000,000 views.

**Output:** [Paste actual MySQL output]

### Query 2 – ORDER BY and LIMIT
Displays the ten records with the highest views.

**Output:** [Paste actual MySQL output]

### Query 3 – DISTINCT
Displays unique countries.

**Output:** [Paste actual MySQL output]

### Query 4 – GROUP BY and Aggregate Functions
Calculates record count, average views and total views by country.

**Output:** [Paste actual MySQL output]

### Query 5 – INNER JOIN, GROUP BY and HAVING
Finds categories with average views above 1,000,000.

**Output:** [Paste actual MySQL output]

### Query 6 – Three-table INNER JOIN
Combines videos, categories and trending records.

**Output:** [Paste actual MySQL output]

### Query 7 – LEFT JOIN
Finds categories without associated videos.
LEFT JOIN preserves every category and returns NULL for unmatched video columns.

**Output:** [Paste actual MySQL output]

### Query 8 – RIGHT JOIN
Displays all videos, including those without trending records.
RIGHT JOIN preserves every video and returns NULL for unmatched trending-record columns.

**Output:** [Paste actual MySQL output]

## 8. Spreadsheet Analysis

Workbook: workbook.xlsx

### Worksheets
- Categories
- Videos
- Trending_Records
- Pivot_Summary
- Summary

### Lookup Formula

The Videos sheet uses VLOOKUP to map category IDs to category names.

Example:

=VLOOKUP(D2,Categories!$A$2:$B$18,2,FALSE)

### Spreadsheet Functions

- COUNTIF: Counts records by country.
- SUM: Calculates total views.
- AVERAGE: Calculates average views.

### Named Range

ViewsRange refers to the views column in Trending_Records.

Formula:

=AVERAGE(ViewsRange)

CountryRange is used in COUNTIF formulas.

### Sorting and Filtering

Trending records are sorted by views in descending order.
Filters are enabled on the data sheets.

### Conditional Formatting

A Top 10% rule highlights records with the highest views.

### PivotTable

The Pivot_Summary sheet contains average views by category and country.

To create a native Excel PivotTable:
1. Select the Trending_Records data.
2. Choose Insert → PivotTable.
3. Add category_name to Rows.
4. Add country to Columns.
5. Add views to Values.
6. Change Value Field Settings to Average.

## 9. SQL and Spreadsheet Cross-Check

| Metric | SQL Result | Excel Result |
|---|---|---|
| Total trending records | [Enter result] | [Enter result] |
| Average views | [Enter result] | [Enter result] |

Investigate differences caused by filtering, missing values or aggregation.

## 10. Conclusion

TrendPulse demonstrates relational database design, data cleaning, SQL querying and spreadsheet analysis using a synthetic trending-video dataset.
