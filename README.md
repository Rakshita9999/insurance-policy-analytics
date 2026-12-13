<div align="center">

# 🛡️ Insurance Policy Analytics

**Business insights solved using MySQL, Excel, Power BI and Tableau**

![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Tableau](https://img.shields.io/badge/Tableau-E97627?logo=tableau&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

![Banner](images/banner.png)

</div>

---

## 📌 Overview

An insurer needs to know who its customers are, which policies are still earning premium, how premium is trending and when policies come up for renewal. This project analyzes insurance policy data to uncover customer, policy, premium, claim and renewal insights using SQL, Excel, Power BI and Tableau.

> ⚠️ The dataset appears synthetic. Findings illustrate analytical method, not real insurer performance.

## 🎯 Business Problem and Objective

| | |
|---|---|
| **Problem** | Only a minority of policies are generating premium, average premium is drifting down and renewals are bunched into a few years. Leadership has no single view of this. |
| **Objective** | Turn raw customer, policy, claim and payment data into KPIs covering portfolio size, policy status, customer mix, product mix, premium trend and renewal timing. |

## 🗂️ Dataset

| Table | Rows | Key fields |
|---|---|---|
| `Customer_Information` | 5,000 | Customer ID, Gender, Age, Occupation, Marital Status |
| `Policy_Details` | 5,000 | Policy ID, Policy Type, Coverage, Premium, Start/End Date, Payment Frequency, Status, Customer ID |
| `Claims` | 5,000 | Claim ID, Claim Amount, Claim Status, Settlement Date, Policy ID |
| `Payment_History` | 5,000 | Payment ID, Date of Payment, Amount Paid, Payment Method, Payment Status, Policy ID |
| `Additional_Fields` | 5,000 | Agent ID, Renewal Status, Policy Discounts, Risk Score, Policy ID |

Coverage window: policies start 2014 to 2024; payments run Dec 2021 to Dec 2024. Details in [`docs/DATABASE_SCHEMA.md`](docs/DATABASE_SCHEMA.md).

## 🏗️ Architecture

```mermaid
flowchart LR
    A[Raw data<br/>5 tables] --> B[Data checks<br/>Excel Data_checks sheet]
    B --> C[MySQL<br/>Business Analysis]
    B --> D[Excel<br/>KPI_Calc + Pivots + Dashboard]
    C --> E[Power BI<br/>25 pages, 59 visuals]
    D --> E
    C --> F[Tableau<br/>23 worksheets]
    E --> G[Executive deck<br/>PowerPoint]
    F --> G
```

## 🔧 Tools

| Tool | Used for |
|---|---|
| MySQL 8 | Data extraction, cleaning, joins, CTEs, window functions and business analysis: joins, `CASE` bucketing, CTEs, `LAG()` window function |
| Excel | `KPI_Calc` (answers + logic), `Pivots`, `Data_checks`, one-page `Dashboard` |
| Power BI | 25 report pages (KPI-question pages, extra chart pages and a combined `Dashboard`), 5 slicers, KPI cards, trend and distribution charts |
| Tableau | 23 worksheets with calculated fields for age groups, active %, growth rate and growth range |
| PowerPoint | Executive summary with insights, challenges and next steps |

## 🧹 Data Quality Checks

The Excel `Data_checks` sheet records 30 checks. Highlights:

| Check | Result |
|---|---|
| Duplicate Customer / Policy / Claim / Payment IDs | 0 |
| Policies with no matching customer | 0 |
| Claims with no matching policy | 0 |
| Zero or negative premiums / claims | 0 / 0 |
| Policies ending before they start | 0 |
| Blank settlement dates | 1,555, matching unsettled claims, so kept as valid |
| Customers vs customers holding a policy | 5,000 vs 3,148, defined as two separate KPIs |

## 📊 Key Results

| KPI | Result |
|---|---|
| Customers / Policies | 5,000 / 5,000 (3,148 customers hold a policy) |
| Active policies | **33.64%** (Active 1,682 · Terminated 1,678 · Lapsed 1,640), ratio 1 : 1.97 |
| Total claim amount | 251.38M (Approved 85.80M) |
| Claim status split | Approved 34.24% · Pending 33.00% · Denied 32.76% |
| Average coverage / premium | 254,563 / 1,052.20 per policy |
| Largest age group | **66+ with 1,408 policies** (28%), then 26-35 (805) and 56-65 (772) |
| Gender (policies) | Other 1,699 · Male 1,677 · Female 1,624 (Male leads Female by 53) |
| Policy type | Health 1,316 (largest) · Property 1,236 · Life 1,234 · Auto 1,214 (smallest) |
| Average premium trend | 1,216 (2014) → 991 (2024); average growth **-1.91% a year** (-1.04% excluding partial 2014) |
| Premium growth range | +4.79% (2022) to -9.74% (2015) |
| Policy endings | Rise from 25 (2016) to a peak of **526 in 2025**, then fall to 33 (2034) |
| Renewal status | Not Renewed 1,685 · Renewed 1,668 · Pending 1,647 |

## 🖼️ Dashboard Preview

| Excel | Power BI | Tableau |
|---|---|---|
| ![Excel](images/excel_dashboard.png) | ![Power BI](images/powerbi_dashboard.png) | ![Tableau](images/tableau_overview.png) |

<details>
<summary><b>Power BI page guide (25 pages)</b></summary>

`Dashboard` combines 21 visuals: KPI cards (Total Policies, Avg Premium, Avg Coverage, Total Claim Amount), status gauge, policy type, payment frequency, renewal status, premium trend, with slicers for Policy Type, Age Group, Policy Status, Payment Frequency and Policy Start Year. Most other pages are named after the KPI question they answer (`Q1` to `Q21`, with `Q14-Q15` combined), plus extra chart pages. See [`docs/POWER_BI_DASHBOARD.md`](docs/POWER_BI_DASHBOARD.md).
</details>

<details>
<summary><b>Tableau worksheet guide (23 worksheets)</b></summary>

Worksheets `Q1` to `Q21` plus `Claim By Claim Status` and `Policies By policies Status`. Calculated fields cover age group, active %, active-to-inactive ratio, gender difference, premium growth rate (`LOOKUP`) and growth range (`WINDOW_MAX - WINDOW_MIN`). See [`docs/TABLEAU_DASHBOARD.md`](docs/TABLEAU_DASHBOARD.md).
</details>

## 🧠 SQL Concepts

`JOIN` · `GROUP BY` · `COUNT/SUM/AVG/MAX/MIN` · conditional aggregation · `CASE WHEN` bucketing · subqueries · CTEs · `LAG() OVER` · `YEAR()` · `ORDER BY ... LIMIT`

Corrections and extensions live in [`sql/kpi_corrections_v2.sql`](sql/kpi_corrections_v2.sql).

```sql
-- Average premium growth by policy start year (Q18, corrected)
WITH yearly AS (
    SELECT YEAR(`Policy Start Date`) AS start_year, AVG(`Premium Amount`) AS avg_premium
    FROM policy_details GROUP BY YEAR(`Policy Start Date`)
),
growth AS (
    SELECT start_year,
           (avg_premium - LAG(avg_premium) OVER (ORDER BY start_year))
             * 100.0 / LAG(avg_premium) OVER (ORDER BY start_year) AS growth_pct
    FROM yearly
)
SELECT ROUND(AVG(growth_pct), 2) AS avg_growth_pct FROM growth WHERE growth_pct IS NOT NULL;
```

## ⚠️ Challenges and Limitations (read this section)

| Challenge | What I did |
|---|---|
| "Premium growth" can mean two things | Excel, Power BI and Tableau use **average premium by policy start year**. The original SQL (Q18-Q20) used **payment totals by payment year**. Both are documented, and v2 SQL adds the start-year version so all tools agree. |
| 2014 has only 11 policies | Reported growth with and without 2014 (-1.91% vs -1.04%). |
| Payments start Dec 2021 | The 2021 stub year (45 payments) makes payment-year growth look like +3,955%. v2 SQL restricts to complete years 2022-2024. |
| About half of payments failed (2,484 of 5,000) | The original payment queries summed every payment. v2 SQL filters to `Successful`. |
| SQL age bands ended at `56+` | Excel, Power BI and Tableau split 56-65 and 66+. v2 SQL uses the same six bands. |
| Claims depth | The original SQL had one claims query. v2 adds claim status split and claims-to-premium by policy type. |

## 🔭 Future Improvements

Retention analysis on lapsed and terminated policies · risk modelling with `Risk Score` and claims · loss ratio and renewal rate KPIs · claim anomaly review (33% of claims pending) · scheduled dashboard refresh.

## 📁 Repository Structure

```
insurance-policy-analytics/
├── README.md
├── LICENSE
├── .gitignore
├── data/                  # dataset notes
├── sql/                   # original 21 KPI queries + v2 corrections
├── excel/                 # workbook: Dashboard, KPI_Calc, Pivots, Data_checks, 5 source sheets
├── power_bi/              # .pbix
├── tableau/               # .twbx
├── presentation/          # executive deck
├── docs/                  # business problem, schema, insights, recommendations, learnings
└── images/                # dashboard screenshots
```

## ▶️ How to Run

1. Install MySQL 8.0+. Create `insurance_policy_db` and import the five sheets from `excel/insurance_analytics_dashboard.xlsx` as CSV (see `docs/DATABASE_SCHEMA.md`).
2. Run `sql/insurance_policy_db.sql`, then `sql/kpi_corrections_v2.sql`.
3. Open the `.xlsx`, `.pbix` (Power BI Desktop) or `.twbx` (Tableau Desktop/Public).

## 🎓 Skills Demonstrated

SQL (joins, CTEs, window functions) · KPI definition · data validation · customer, product and retention analysis · premium trend analysis · Excel (PivotTables, formulas, `UNIQUE`, `SUMIFS`) · Power BI · Tableau calculated fields · cross-tool reconciliation · stakeholder presentation.

## 👩‍💻 Author

**Rakshita**, aspiring Data Analyst, Bangalore
[LinkedIn](https://www.linkedin.com/in/YOUR-HANDLE) · [GitHub](https://github.com/YOUR-USERNAME) · [Portfolio](#)

## 📄 License

MIT. See [LICENSE](LICENSE).
