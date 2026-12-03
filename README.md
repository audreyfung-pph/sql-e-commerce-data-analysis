# SQL E-commerce Data Analysis

Business-driven SQL analyses of an e-commerce company using **MySQL**. Each analysis starts with a business question, explores the data, and ends with an interpretation and a suggested next step.

The data is the fictional *Maven Fuzzy Factory* database from Maven Analytics' course *Advanced SQL: MySQL for Ecommerce Data Analysis*.

## Analyses

| # | Analysis | Key finding |
|---|---|---|
| 1 | [Traffic Source Analysis & Bid Optimisation](./Traffic%20Source%20Analysis/README.md) | Desktop converts at 3.373% vs 0.096% for mobile, pointing to a bid reallocation opportunity for the top traffic source Gsearch |
| 2 | Website Performance Analysis | [one-line finding] |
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

<!--
### 2. Website Performance Analysis
-->

## Tools & Techniques

- **Tools:** MySQL (database), MySQL Workbench (query editor), Python (pandas, matplotlib) for charts
- **SQL techniques:** aggregation, joins, conditional aggregation, date filtering, conversion rate calculation, time-series analysis
