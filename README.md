# SQL E-commerce Data Analysis

SQL analyses of an e-commerce business using **MySQL**, each starting from a business question and ending with an interpretation and next step. The data is the fictional *Maven Fuzzy Factory* database from Maven Analytics' course *Advanced SQL: MySQL for Ecommerce Data Analysis*.

## Analyses

| # | Analysis | Status |
|---|---|---|
| 1 | [Traffic Source Analysis & Bid Optimisation](./traffic_source_analysis/README.md) | Complete |
| 2 | Website Performance Analysis | In progress |
| 3 | [Analysis Area 3] | Planned |
| 4 | [Analysis Area 4] | Planned |

## Highlights: Traffic Source Analysis & Bid Optimisation

I investigated which traffic sources drive the business, how well the largest one converts, and whether bid adjustments show up in traffic.

- **Top source:** Gsearch non-brand search (`gsearch / nonbrand`) drives the most sessions, but converts at a relatively low rate, which raised concerns about ad spend efficiency.
- **Bid reduction:** Sessions from the campaign fell after the 12 April 2012 bid reduction.
- **Device gap:** Desktop converts at **3.373%** vs **0.096%** for mobile, pointing to an opportunity to shift bids from mobile to desktop.
- **Follow-up:** After device-level bid adjustments, mobile sessions fell and desktop sessions rose, in line with the intended direction.
- **Caveat:** Traffic and conversion rates alone can't show whether profitability improved. That needs cost, revenue and ROAS analysis.

[See the full analysis and queries](./traffic_source_analysis/README.md)

## Tools & Techniques

- **Stack:** MySQL
- **SQL techniques:** aggregation, joins, conditional aggregation, subqueries, date filtering, conversion rate calculation, time-series analysis

## Acknowledgements

Based on Maven Analytics' *Advanced SQL: MySQL for Ecommerce Data Analysis*. The course provides the database and exercises; the queries, analysis and interpretation are my own work as part of my ongoing development of practical SQL and data analysis skills.
