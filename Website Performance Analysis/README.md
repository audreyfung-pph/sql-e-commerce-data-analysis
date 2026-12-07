# Website Performance Analysis

## Overview

This analysis looks at how well the website turns visitors into customers, using two core e-commerce metrics:

- **Bounce rate:** the share of sessions that view only one page before leaving.
- **Conversion funnel click-through rate:** the share of sessions that move from each page to the next, from landing page through to the order confirmation.

It starts by exploring which pages matter, then uses both metrics to find weak points and measure whether the fixes worked.

| Step | Question | Script |
|---|---|---|
| 1 | Which pages get the most views? | `01_Finding_Top_Website_Pages.sql` |
| 2 | Which pages are most used as the entry point? | `02_Finding_Top_Entry_Pages.sql` |
| 3 | How well does the top landing page keep visitors? | `03_Calculating_Bounce_Rates.sql` |
| 4 | Does the new landing page bounce less than the old one? | `04_Analysing_Landing_Page_Tests.sql` |
| 5 | Did the switch to the new page show up in overall bounce rate? | `05_Landing_Page_Trend_Analysis.sql` |
| 6 | Where do visitors drop out of the purchase funnel? | `06_Building_Conversion_Funnels.sql` |
| 7 | Did the new billing page improve conversion? | `07_Analysing_Conversion_Funnel_Tests.sql` |

## Part 1: Landing Page Performance

### Step 1-2: Top pages and entry pages

Page views were counted by URL, then each session's first page view was identified to find which pages visitors land on. The homepage (`/home`) is both the most viewed page and the most used entry point.

### Step 3: Bounce rate of the top landing page

Each session's page views were counted, and a session was a bounce if it had only one. `/home` has a bounce rate of about **60%**, which is high enough to justify testing an alternative.

### Step 4: Testing a new landing page

A new landing page, `/lander-1`, was launched. For sessions from the `gsearch / nonbrand` campaign while both pages were live, bounce rates were compared:

| Landing page | Bounce rate |
|---|---|
| `/home` | ~58% |
| `/lander-1` | ~53% |

`/lander-1` bounced about 5 percentage points less, a relative reduction of roughly **8.6%** ((0.58 - 0.53) / 0.58).

### Step 5: Trending bounce rate after the switch

The company moved all campaign traffic to `/lander-1`. Weekly bounce rate and sessions per landing page were tracked across the transition.

<p align="center">
  <img src="./images/weekly_bounce_rate.png" alt="Weekly bounce rate and landing page sessions during the switch from /home to /lander-1" width="600">
</p>

**Finding:** Overall bounce rate fell from about [6x]% to [5x]% as traffic moved to the new page, confirming the improvement carried through to the whole campaign.

## Part 2: Conversion Funnel

### Step 6: Building the funnel

Sessions from the `gsearch / nonbrand` campaign were tracked page by page through the funnel: landing page → products → product page → cart → shipping → billing → order confirmation. Click-through rate was calculated at each step.

| Funnel step | Click-through rate |
|---|---|
| **Landing page → Products** | **47.07%** |
| Products → Product page | 74.09% |
| **Product page → Cart** | **43.59%** |
| Cart → Shipping | 66.62% |
| Shipping → Billing | 79.34% |
| **Billing → Order** | **43.77%** |

**Finding:** Three steps fall below 50% click-through (in bold): the landing page, the individual product page, and the billing page. These are the biggest opportunities to recover lost sales.

### Step 7: Testing a new billing page

In response, a new billing page (`/billing-2`) was introduced. Billing-to-order rates were compared from the date it first appeared:

| Billing page | Billing-to-order rate |
|---|---|
| `/billing` | ~45% |
| `/billing-2` | ~62% |

**Finding:** The new page converts substantially better, so the change was a success.

## Business Implications

Replacing the landing page and the billing page each produced a measurable improvement. The landing page and product page steps also fall below 50% click-through, so they are natural candidates for the next round of testing.

## SQL Techniques

Temporary tables · subqueries · multi-step data preparation · conditional aggregation (pivoting rows into columns) · `LEFT JOIN` · `HAVING` · `MIN` / `MAX` flags for session-level funnel tracking · date filtering · weekly time-series analysis · rate calculations
