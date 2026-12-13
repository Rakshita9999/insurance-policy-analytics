# SQL Analysis

Source: [`../sql/insurance_policy_db.sql`](../sql/insurance_policy_db.sql) (21 queries) and [`../sql/kpi_corrections_v2.sql`](../sql/kpi_corrections_v2.sql).

| Q | Business question | Technique |
|---|---|---|
| 1-2 | Total customers, total policies | `COUNT(*)` |
| 3 | Total claim amount | `SUM` |
| 4-5 | Average coverage, average premium | `AVG` |
| 6 | Active policy % | conditional aggregation (`COUNT(CASE WHEN ...)`) |
| 7-8 | Policies by status, top status | `GROUP BY`, `ORDER BY ... LIMIT 1` |
| 9 | Active vs inactive ratio | conditional aggregation, `CONCAT` |
| 10-11 | Top age group, top 3 | `JOIN`, `CASE` bucketing, subquery |
| 12-13 | Gender participation and gap | `JOIN`, `ABS`, conditional `SUM` |
| 14-17 | Largest/smallest policy type, Auto vs Health, total | `GROUP BY`, `IN` |
| 18-20 | Premium growth, trend, growth range | CTEs, `LAG() OVER` |
| 21 | Policies ending per year, 2016-2034 | `YEAR()`, `GROUP BY` |

## Review notes (what I would fix, and did in v2)
| Query | Issue | Fix in v2 |
|---|---|---|
| Q10-Q11 | `ELSE '56+'` merges 56-65 and 66+ and would report a different top band than Excel, Power BI and Tableau (66+). | Six explicit bands plus `Unknown`; `DENSE_RANK()` shows ties. |
| Q18 | Returns yearly totals, not a growth rate. | Average premium growth by start year using `LAG()`. Expected -1.91% (-1.04% excluding 2014). |
| Q18-Q20 | Sum `Amount Paid` without filtering `Payment Status`; about half of payments failed. | Filter `Successful`. |
| Q19-Q20 | Payments start Dec 2021, so 2021 is a stub year and 2021 to 2022 growth reads about +3,955%. | Restrict to 2022-2024. Replicated result: 2023 -0.60%, 2024 -5.24%. |
| Q8, Q12, Q14, Q15 | `LIMIT 1` hides ties. | Use `RANK()` where ties matter. |
| Claims | Only one claims query (Q3). | Added claim status split and claims-to-premium by policy type. |

The payment-year figures were replicated in pandas; confirm them in your MySQL instance before quoting them.
