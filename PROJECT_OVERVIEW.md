# Project Overview

| Item | Detail |
|---|---|
| Domain | Insurance analytics |
| Data | 5 tables, 5,000 rows each, synthetic |
| Questions answered | 21 KPI questions (see `KPI_Questions.docx`) |
| Tools | MySQL, Excel, Power BI, Tableau, PowerPoint |

## Workflow
1. **Validate**: 30 data checks in Excel (duplicates, orphans, blanks, date logic, ranges).
2. **Define**: write each KPI as a business question with a stated logic.
3. **Query**: answer in MySQL using joins, `CASE`, CTEs and `LAG()`.
4. **Cross-check**: compute the same KPIs in Excel with `COUNTIF`, `SUMIFS`, `UNIQUE` and PivotTables.
5. **Visualise**: Excel dashboard, Power BI report (25 pages, 59 visuals), Tableau workbook (23 worksheets).
6. **Communicate**: executive deck with insights, challenges and prioritised next steps.

## Deliverables
| Folder | Contents |
|---|---|
| `sql/` | Original 21 queries and v2 corrections |
| `excel/` | Workbook with Dashboard, KPI_Calc, Pivots, Data_checks and source sheets |
| `power_bi/` | `.pbix` report |
| `tableau/` | `.twbx` workbook |
| `presentation/` | Executive deck |
