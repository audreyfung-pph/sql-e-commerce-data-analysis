# SQL E-commerce Data Analysis

## 1. Project Overview

This repository contains a series of SQL-based analyses of an e-commerce business, using MySQL to explore business data, investigate key business questions, and generate actionable insights.

The project follows an iterative, business-driven approach to data analysis. Each investigation starts with a business question, uses SQL to explore the relevant data, and interprets the findings to identify potential business opportunities or areas requiring further investigation.

The analyses are based on the fictional e-commerce business database **Maven Fuzzy Factory**, provided as part of the Maven Analytics course.

**Key Areas of Analysis:**

1. Traffic Source Analysis & Bid Optimisation
2. Website Performance Analysis
3. [Analysis Area 3 — To Be Added]
4. [Analysis Area 4 — To Be Added]

### 2.1 Traffic Source Analysis & Bid Optimisation

This analysis investigates the performance of the different traffic sources driving visitors to Maven Fuzzy Factory, with a particular focus on the `gsearch / nonbrand` campaign.

The investigation progresses from identifying the largest traffic source to evaluating its conversion performance, examining changes in traffic volume following bid adjustments, and exploring differences in performance between desktop and mobile users.

**Key Business Questions:**

- Which traffic sources generate the most website sessions?
- How effectively does the largest traffic source convert visitors into orders?
- Did a reduction in advertising bids correspond with a decrease in website traffic?
- Do desktop and mobile users have significantly different conversion rates?
- Are device-specific bid adjustments reflected in subsequent traffic patterns?

**Key Findings:**

- Google's non-brand search campaign (`gsearch / nonbrand`) is the largest source of website traffic.
- The campaign has a relatively low session-to-order conversion rate, raising questions about the efficiency of its advertising spend.
- Website sessions from the campaign decreased following a bid reduction on 12 April 2012.
- Desktop traffic has a conversion rate of **3.373%**, compared with **0.096%** for mobile traffic.
- Subsequent traffic trends show decreasing mobile sessions and increasing desktop sessions, consistent with the intended direction of device-specific bid adjustments.

**Business Implications:**

The substantial difference in conversion performance between desktop and mobile suggests an opportunity to optimise advertising bids by device type.

However, traffic volume and conversion rates alone are insufficient to establish whether the bid adjustments improved overall profitability. Further analysis of advertising costs, revenue and return on advertising spend (ROAS) would be needed.

**SQL Techniques Used:**

- Aggregation and grouping
- `GROUP BY` and `ORDER BY`
- `LEFT JOIN`
- Conditional aggregation
- Date filtering
- Weekly time-series analysis
- Conversion rate calculation

For the detailed investigation and SQL queries, see the [Traffic Source Analysis](./traffic_source_analysis/README.md) folder.

### 2.2 Website Performance Analysis

### 2.3 [Analysis Area 3 — To Be Added]

### 2.4 [Analysis Area 4 — To Be Added]

## 3. Tools & Technologies

- **Database:** MySQL
- **Query Language:** SQL
- **Database:** Maven Fuzzy Factory — a fictional e-commerce business database provided by Maven Analytics.
- **Key SQL Techniques:** Data aggregation, joins, conditional aggregation, filtering, subqueries, conversion rate calculations and time-series analysis.

## 4. Acknowledgements

This project is based on the course **Advanced SQL: MySQL for Ecommerce Data Analysis** by Maven Analytics.

The fictional Maven Fuzzy Factory database and course exercises provide the foundation for the business questions and analytical investigations presented in this repository.

The SQL queries, analysis and interpretation of findings are documented as part of my ongoing development of practical SQL and data analysis skills.
