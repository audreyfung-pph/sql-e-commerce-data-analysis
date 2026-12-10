# Traffic Source Analysis & Bid Optimisation

Part of the **SQL E-commerce Data Analysis** project, based on the fictional *Maven Fuzzy Factory* database from Maven Analytics' course *Advanced SQL: MySQL for Ecommerce Data Analysis*.

## Overview

This analysis follows one line of investigation: find the largest traffic source, assess how well it converts, and test whether bid changes show up in traffic. Each step answers a business question, and its result raises the next.

| Step | Question | Script |
|---|---|---|
| 1 | Which traffic source drives the most sessions? | [`01_Finding_Top_Traffic_Sources.sql`](./SQL_scripts/01_Finding_Top_Traffic_Sources.sql) |
| 2 | How well does that source convert? | [`02_Traffic_Source_Conversion_Rate.sql`](./SQL_scripts/02_Traffic_Source_Conversion_Rate.sql) |
| 3 | Did lowering the bid reduce traffic? | [`03_Traffic_Source_Trending.sql`](./SQL_scripts/03_Traffic_Source_Trending.sql) |
| 4 | Do desktop and mobile convert differently? | [`04_Bid_Optimization_for_Paid_Traffic.sql`](./SQL_scripts/04_Bid_Optimization_for_Paid_Traffic.sql) |
| 5 | Did device-specific bid changes shift traffic? | [`05_Trending_with_Granular_Segments.sql`](./SQL_scripts/05_Trending_with_Granular_Segments.sql) |

The full walkthrough, with questions, SQL code, result tables, plots and conclusions in one place, is in [Traffic_Source_Analysis_Report.ipynb](./Traffic_Source_Analysis_Report.ipynb).

## Step 1: Finding the Top Traffic Source

**Question:** Which UTM source and campaign generate the most website sessions?

Sessions before 12 April 2012 were grouped by `utm_source`, `utm_campaign` and `http_referer`.

**Finding:** `gsearch / nonbrand` is the largest source of traffic, so it becomes the focus of the rest of the analysis.

## Step 2: Measuring Conversion Rate

**Question:** How effectively does `gsearch / nonbrand` turn sessions into orders?

Sessions were joined to orders (`LEFT JOIN`) to calculate the session-to-order conversion rate for sessions before 14 April 2012.

| sessions | orders | session_to_order_conv_rt |
|---|---|---|
| 3895 | 112 | 2.88% |

**Finding:** The conversion rate is low [(x.xx%)], which raises questions about whether the campaign's ad spend is being used efficiently. The company responded by reducing its bid on 12 April 2012.

## Step 3: Trending Sessions After the Bid Reduction

**Question:** Is the bid reduction reflected in website traffic?

Weekly `gsearch / nonbrand` sessions were tracked up to 12 May 2012.

<img src="./images/weekly_sessions.png" alt="Weekly gsearch nonbrand sessions" width="600">

**Finding:** Sessions fell after the bid reduction, consistent with lower bids buying less traffic.

## Step 4: Segmenting by Device Type

**Question:** The campaign had been bid uniformly across devices. Do some devices perform better than others?

Sessions, orders and conversion rate were broken down by `device_type` for sessions before 11 May 2012.

| device_type | sessions | orders | conv_rt |
|---|---|---|---|
| desktop | 3911 | 146 | 3.373% |
| mobile | 2492 | 24 | 0.096% |

**Finding:** Desktop converts far better than mobile (**3.373%** vs **0.096%**). This suggests shifting bids away from mobile and towards desktop.

## Step 5: Checking the Effect of Device-Level Bids

**Question:** Did the device-specific bid adjustments change traffic as intended?

Weekly desktop and mobile sessions were compared using conditional aggregation (`COUNT(DISTINCT CASE WHEN ...)`) between 15 April and 9 June 2012.


<img src="./images/weekly_sessions_by_device.png" alt="Weekly gsearch nonbrand sessions by device" width="600">


**Finding:** Mobile sessions decreased while desktop sessions increased, in line with the intended direction of the adjustments.

## Business Implications

The gap in conversion between desktop and mobile is a clear opportunity to optimise bids by device. However, traffic volume and conversion rates alone cannot show whether the changes improved profitability. That would require further analysis of advertising costs, revenue and return on ad spend (ROAS).

## SQL Techniques

`GROUP BY` / `ORDER BY` aggregation · `LEFT JOIN` · conditional aggregation · date filtering · weekly time-series analysis · conversion rate calculation
