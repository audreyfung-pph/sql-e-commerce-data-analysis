# SQL E-commerce Data Analysis

Business-driven SQL analyses of an e-commerce company using **MySQL**. Each analysis starts with a business question, explores the data, and ends with an interpretation and a suggested next step.

The data is the fictional *Maven Fuzzy Factory* database from Maven Analytics' course *Advanced SQL: MySQL for Ecommerce Data Analysis*.

- **Tools:** MySQL (database), MySQL Workbench (query editor), Python (pandas, matplotlib) for charts
- **SQL techniques:** aggregation, joins, conditional aggregation (pivoting), temporary tables, subqueries, multi-step data preparation, date filtering, time-series analysis
- **Business concepts:** traffic source analysis, bid optimisation, conversion rate, bounce rate, conversion funnel analysis, landing page and billing page testing, device segmentation

## Dataset

The *Maven Fuzzy Factory* database models an online retailer selling toys, with data on website traffic, user behaviour, orders and refunds.

| Table | Description | Rows |
|---|---|---|
| `website_sessions` | One row per website visit, with traffic source, campaign and device type | 472,871 |
| `website_pageviews` | One row per page viewed within a session | 1,188,124 |
| `orders` | One row per customer order | 32,313 |
| `order_items` | One row per item within an order | 40,025 |
| `order_item_refunds` | One row per refunded item | 1,731 |
| `products` | Product catalogue | 4 |

## Analyses

| # | Analysis | Key finding |
|---|---|---|
| 1 | [Traffic Source Analysis & Bid Optimisation](./Traffic%20Source%20Analysis/README.md) | Desktop converts at 3.373% vs 0.096% for mobile, pointing to a bid reallocation opportunity for the top traffic source Gsearch |
| 2 | [Website Performance Analysis](./Website%20Performance%20Analysis/README.md) | Replacing the landing page and billing page cut bounce rate and lifted billing-to-order conversion from ~45% to ~62% |
<!-- | 3 | [Analysis Area 3] | [one-line finding] | -->
<!-- | 4 | [Analysis Area 4] | [one-line finding] | -->

## Highlights

### 1. Traffic Source Analysis & Bid Optimisation

I investigated which traffic sources drive the business, how well the largest one converts, and whether bid adjustments show up in traffic.

- **Top source:** Google non-brand search (`gsearch / nonbrand`) drives the most sessions, but converts at a relatively low rate, which raised concerns about ad spend efficiency.
- **Bid reduction:** Sessions from the campaign fell after the 12 April 2012 bid reduction.
- **Device gap:** Desktop converts at **3.373%** vs **0.096%** for mobile, suggesting bids should shift from mobile to desktop.
- **Follow-up:** After device-level bid adjustments, mobile sessions fell and desktop sessions rose, in line with the intended direction.
- **Caveat:** Traffic and conversion rates alone can't show whether profitability improved. That would need cost, revenue and ROAS analysis.

<p align="center">
  <img src="./Traffic Source Analysis/images/weekly_sessions_by_device.png" alt="Weekly desktop vs mobile sessions after device-level bid adjustments" width="600">
</p>

[See the full analysis and queries](./traffic_source_analysis/README.md)

### 2. Website Performance Analysis

I used bounce rate and conversion funnel analysis to find weak points on the website and test whether the fixes worked.

- **Landing page:** The top landing page (`/home`) had a bounce rate of about **60%**.
- **Landing page test:** The new `/lander-1` bounced less than `/home` (**53% vs 58%**, about an 8.6% relative reduction), and after the switch overall bounce rate fell from about [6x]% to [5x]%.
- **Funnel:** The landing, product and billing pages each had click-through rates below 50%, making them the main drop-off points.
- **Billing page test:** The new billing page raised billing-to-order conversion from about **45% to 62%**.

<p align="center">
  <img src="./Website%20Performance%20Analysis/images/weekly_bounce_rate.png" alt="Weekly bounce rate and landing page sessions during the switch from /home to /lander-1" width="600">
</p>

[See the full analysis and queries](./Website%20Performance%20Analysis/README.md)

