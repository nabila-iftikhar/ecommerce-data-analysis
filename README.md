# E-commerce Revenue Intelligence & Customer Analytics

Revenue intelligence case study: from raw orders data to SQL customer analytics, an Excel
dashboard and business recommendations — the full workflow of a data analyst.

> Sample/practice data only — 520 generated orders for 2025, created for
> learning and portfolio purposes. No real customers or company data.

## Business questions
1. How much revenue did we make, and what is the average order value?
2. Which months, cities and categories drive revenue?
3. Which products and customers matter most?
4. How big is the cancelled/returned problem, and where?

## Files
| File | Purpose |
|---|---|
| `sample_ecommerce_orders.csv` | 520 sample orders (customer, city, category, product, amount, status) |
| `analysis_queries.sql` | KPI, monthly/city/category revenue, top products, repeat customers, cancellation rate |

## How to run
1. **SQL:** create the table from `analysis_queries.sql`, import the CSV
   (phpMyAdmin → Import), then run each query.
2. **Excel dashboard:** open the CSV → Insert → PivotTable. Build:
   revenue by month (line chart), revenue by city (bar chart),
   revenue by category (bar chart), KPI cards with `SUMIFS`/`COUNTIFS`
   for completed revenue, orders and average order value; add City and
   Status slicers.

## Findings (from the sample data)
- **520 orders; 443 completed, 50 cancelled (9.6%), 27 returned (5.2%).**
- **Completed revenue PKR 5,610,700; average order value PKR 12,665.**
- Top city: **Karachi (PKR 1,084,200)**, then Multan and Faisalabad.
- Top category: **Beauty (PKR 1,760,400)**, then Home, then Electronics.
- Best month: **May 2025 (PKR 613,400)**; weakest: September (PKR 264,700).
- Top product: **Face Serum (PKR 849,600)**, then Table Lamp, Kitchen Organiser.
- **127 of 166 customers (76.5%) ordered more than once** — strong repeat base.

## Recommendations (template, based on sample findings)
- Protect the repeat-customer base: loyalty offers for customers with 3+ orders.
- Investigate September's dip and the 9.6% cancellation rate by category/city
  before running promotions.
- Give Beauty and Home more homepage/visibility; test bundles around
  Face Serum and Table Lamp.
- Focus delivery/warehouse capacity on Karachi, Multan and Faisalabad.

## Tools
MySQL · SQL · Microsoft Excel (pivot tables, SUMIFS/COUNTIFS, charts, slicers)


## Files in this repository

- [`Ecommerce_Analysis.xlsx`](https://github.com/nabila-iftikhar/ecommerce-data-analysis/blob/main/Ecommerce_Analysis.xlsx) — Excel dashboard + findings (completed-revenue KPIs, city/category/month charts)
- [`sample_ecommerce_orders.csv`](https://github.com/nabila-iftikhar/ecommerce-data-analysis/blob/main/sample_ecommerce_orders.csv) — 520 sample orders
- [`analysis_queries.sql`](https://github.com/nabila-iftikhar/ecommerce-data-analysis/blob/main/analysis_queries.sql) — SQL KPI and revenue queries
