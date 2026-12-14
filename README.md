# E-Commerce Sales Analysis with SQL Server (T-SQL)

End-to-end SQL analysis of the Olist Brazilian E-Commerce dataset covering database setup, data quality validation, sales trends, category performance, delivery vs. satisfaction, and RFM segmentation.

## Dataset & Tools
- **Dataset:** Brazilian E-Commerce Public Dataset by Olist (Kaggle, CC BY-NC-SA 4.0) — 9 relational tables (`customers`, `orders`, `order_items`, `payments`, `reviews`, `products`, `category_name`, `sellers`, `geolocation`), values in BRL.
- **Tools:** SQL Server · T-SQL · SQL Server Management Studio (SSMS)

## Repository Structure

    ├── README.md
    ├── 01_setup.sql                    # Database schema, constraints, BULK INSERT
    ├── 02_data_quality_checks.sql      # Missing values, anomalies, timestamp checks
    ├── 03_monthly_sales_trend.sql      # Monthly revenue, top months, Nov 2017 spike
    ├── 04_top_categories.sql           # Top/bottom categories by revenue, AOV, reviews
    ├── 05_delivery_vs_satisfaction.sql # Delivery buckets, late rate vs. review scores
    └── 06_rfm_segmentation.sql       # Customer-level RFM scoring & segmentation

## Key Findings
- **Data Quality:** 610 products lack category names; 166 orders have purchase timestamps later than carrier handover; 8 delivered orders lack delivery dates; 9 zero/negative payments are valid `voucher`/`not_defined` records.
- **Sales Trend:** November 2017 is the top-performing month (7,289 orders, R$ 1,153,364.20 incl. freight), followed by April 2018 (R$ 1,132,878.93) and May 2018 (R$ 1,128,774.52). November 24, 2017 spiked to 1,147 orders (R$ 175,178.46), aligning with Black Friday.
- **Top Categories:** `health_beauty` (R$ 1,233,131.72, 8,647 orders, AOV R$ 142.61), `watches_gifts` (R$ 1,166,176.98, 5,495 orders, AOV R$ 212.23), and `bed_bath_table` (R$ 1,023,434.76, 9,272 orders, AOV R$ 110.38) generate R$ 3,422,743.46 combined.
- **Delivery vs. Satisfaction:** 8.11% of orders arrived late. Average review scores drop as delivery takes longer: 0-3 days: 4.46, 4-7 days: 4.40, 8-14 days: 4.30, 14+ days: 3.68.
- **RFM Segmentation:** `New Customers` leads in share (38.71% of customers, 38.34% of revenue / R$ 5,069,347.52). `At Risk (High Value)` represents 14.67% of customers (13,691) but 28.79% of revenue (R$ 3,806,351.18, avg. spend R$ 278.02, avg. recency 442 days), while `Champions` makes up 1.29% of customers (2.46% of revenue).

## Business Recommendations
- Scale inventory and logistics capacity before seasonal peaks like Black Friday.
- Reduce late deliveries (8.11%) and 14+ day shipping times where review scores drop sharply (3.68).
- Target `New Customers` and `At Risk (High Value)` segments with retention and win-back campaigns.
- Prioritize high-AOV categories like `watches_gifts` (R$ 212.23 AOV) alongside high-volume leaders.

## Notes & How to Reproduce
- Only `delivered` orders are included in revenue metrics. Monthly revenue includes freight (`price + freight_value`); category and RFM metrics use item `price`. Products without categories (610) are excluded via `INNER JOIN`.
- Download the CSV files from Kaggle, update file paths in `01_setup.sql`, and execute scripts `01` through `06` sequentially in SSMS.

## Author
Elmir Ismayilov — Computer Engineering, Baku Higher Oil School  
[LinkedIn](#) · [GitHub](https://github.com/elmirismayil)
