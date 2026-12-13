# Power BI Dashboard

File: `../power_bi/insurance_analytics_dashboard.pbix`. 25 report pages, 59 visuals.

## Pages
- **Dashboard** (21 visuals): KPI cards (Total Policies, Avg Premium, Avg Coverage, Total Claim Amt.), an Active Policies % gauge, Policies by Type, Policies by Payment Frequency, Status pie, Renewal Status bar, premium trend line, age distribution.
- **Question pages**: pages named `Q1` to `Q21` (Q14-Q15 combined), each with the visual that answers that KPI question.
- **Chart pages**: `charts`, `charts 2`, `Charts 3` and `Page 2` hold exploratory visuals (claims by status, payment method and status, marital status, occupation, treemap of premium by policy type, policy end year by type).

## Interactivity
5 slicers (Policy Type, Age Group, Policy Status, Payment Frequency, Policy Start Year) and a "Clear all Slicer" button.

## Measures seen in the report
Total Customers, Total Policies, Total Claim Amount, Average Coverage, Average Premium, Active Policy Percentage, Gender Policy Difference, Yearly Premium Growth Rate, Average Premium Growth Rate, Premium Growth Rate Difference.

## Visual mix
10 cards, 4 card visuals, 8 donut charts, 9 clustered bar charts, 4 line charts, 1 gauge, 1 treemap, 1 combo chart, plus column charts.

## Headline readings
Active 33.64% · 5,000 policies · 251.38M claims · premium growth swings from -9.74% to +4.79% · renewals split evenly with 1,685 policies not renewed.

## Improvement ideas
Consolidate the 25 pages into 3 to 4 purposeful pages (Overview, Customers, Premium and Renewals, Claims); hide the per-question pages; add tooltips and drill-through from age group to policy detail.
