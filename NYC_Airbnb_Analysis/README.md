# NYC Airbnb Listings: Pricing and Supply Analysis

**Excel · SQL Server · Python (Pandas) · Power BI · DAX · Power Query**

End-to-end data analytics project on 48,895 New York City Airbnb listings (2019 snapshot), covering data cleaning, exploratory data analysis (EDA), SQL analysis, data reconciliation and an interactive Power BI dashboard.

> Independent project using public data. Not affiliated with or endorsed by Airbnb.

## Business problem

Where are listings concentrated, what does a typical night cost, and how do price and host patterns differ by borough and room type?

This descriptive analysis gives hosts, prospective hosts and marketplace teams a baseline for:

- **Price benchmarking** by borough and room type
- **Supply concentration** across boroughs
- **Host segmentation** into single-listing and multi-listing hosts
- **Data quality** awareness before the figures are used for decisions

## Dashboard

![Page 1: Market Atlas](NYC_Airbnb_Analysis/01_dashboard_page1_overview.png)
![Page 2: Pricing and Hosts](screenshots/02_dashboard_page2_pricing_hosts.png)

PDF version: [`07_Documentation/NYC_Airbnb_Dashboard.pdf`](07_Documentation/NYC_Airbnb_Dashboard.pdf)

## Business questions

1. Which borough has the most listings?
2. Which room type has the highest average price?
3. Which borough has the highest average price per night?
4. In which month were the most last reviews posted, in each borough?

## Key insights

- **Supply concentration:** Manhattan (21,661) and Brooklyn (20,104) hold **85.4%** of listings.
- **Price by room type:** an entire home averages **$211.81** per night, about three times a shared room (**$70.25**). A private room averages $89.81.
- **Right-skewed prices:** the mean (**$152.76**) is well above the median (**$106**), so the median better describes a typical listing.
- **Outliers:** about 6% of listings are priced above $334, and 2,155 of those 2,972 are in Manhattan.
- **Host segmentation:** 66.1% of listings belong to single-listing hosts, while 38 hosts with 21 or more listings hold 4.5%.
- **Price segmentation:** 17.3% of Manhattan listings are Premium (over $250), against 3.1% in the Bronx, where 75.4% are Budget (under $100).
- **Review activity:** last-review dates peak in June 2019 (12,601 listings). This reflects review activity, not bookings, and is most likely an effect of data collection timing.

Price statistics use listings with a price above $0. Counts use all 48,895 listings.

## Skills and workflow

| Area | Techniques | Files |
|---|---|---|
| Data cleaning (Excel) | Data profiling, data quality audit, data dictionary, cleaning log, flag columns, pivot tables, COUNTIFS/SUMIFS | `02_Excel/` |
| SQL analysis (SQL Server) | Joins, subqueries, CTEs, window functions (ROW_NUMBER), aggregation (GROUP BY, HAVING), CASE, NULL handling, date functions, views | `03_SQL/` |
| EDA (Python, Pandas) | Data wrangling, missing value handling, outlier detection, distribution analysis, data visualization | `04_Python/` |
| Business intelligence (Power BI) | Power Query, data modeling (table relationship), DAX measures, interactive dashboard, synced slicers | `06_PowerBI/` |

## Data quality

Issues were flagged and documented instead of deleted.

| Issue | Decision |
|---|---|
| 16 blank listing names, 21 blank host names | Filled with "Not Provided" |
| 10,052 listings with no review date or reviews per month | Left blank (never reviewed); `has_reviews` flag added |
| 11 listings with price 0 | Flagged and excluded from price statistics |
| 14 listings with a minimum stay over 365 nights | Flagged as outliers |
| 17,533 listings with 0 days available | Labelled "Not Available" |
| 243 repeated name and host pairs | Kept; not enough evidence of duplication |

## Data reconciliation and validation

- 11 key metrics from SQL Server were independently reproduced in Pandas from the raw CSV. All matched.
- Dashboard figures were checked against SQL and Python results: <<EDIT: number of checks>>. See `07_Documentation/Dashboard_Validation.xlsx`.

## Dataset

- **File:** `AB_NYC_2019.csv` (New York City Airbnb Open Data), kept unchanged in `01_Data/raw/`
- **Size:** 48,895 rows, 16 columns
- **Period:** 2019 snapshot (last review dates run from 2011 to July 2019)
- **Source:** <<EDIT: add the download link>>

## Limitations

- The 2019 snapshot does not describe today's market.
- Review dates show review activity, not bookings, and each listing counts once, in the month of its latest review.
- There are no revenue, occupancy or guest-rating fields, so none are reported.
- The data cannot explain why prices or activity differ between areas.

## Repository structure

```
NYC-Airbnb-Listings-Analytics/
├── 01_Data/
│   ├── raw/        AB_NYC_2019.csv
│   └── cleaned/    cleaned_listings.csv
├── 02_Excel/       NYC_Airbnb_Working.xlsx, Data_Dictionary.xlsx
├── 03_SQL/         analytical_queries.sql, views.sql
├── 04_Python/      Airbnb_Analysis.ipynb, reconciliation.csv
├── 06_PowerBI/     NYC_Airbnb_Dashboard.pbix
├── 07_Documentation/  README.md, NYC_Airbnb_Dashboard.pdf, Dashboard_Validation.xlsx
└── screenshots/
```

## How to open the dashboard

Open `06_PowerBI/NYC_Airbnb_Dashboard.pbix` in Power BI Desktop. The data is stored inside the file, so no database connection is needed. The map visual needs an internet connection.
