# Tableau Workbook

File: `../tableau/insurance_analytics_workbook.twbx`. Data source: Customer Information joined with policy data (Payment History, Claims and Additional Fields related to it). **23 worksheets**, `Q1` to `Q21` plus `Claim By Claim Status` and `Policies By policies Status`.

## Calculated fields
| Purpose | Logic |
|---|---|
| Age group | `IF [Age] <= 25 THEN "18-25" ... ELSE "66+"` (six bands) |
| Active policy % | `COUNTD(IF [Status]="Active" THEN [Policy ID] END) / COUNTD([Policy ID]) * 100` |
| Active-to-inactive ratio | `COUNTD(active) / COUNTD(non-active)` |
| Gender difference | `ABS(COUNTD(Male policies) - COUNTD(Female policies))` |
| Start / End year | `YEAR([Policy Start Date])`, `YEAR([Policy End Date])` |
| Premium growth | `(AVG([Premium Amount]) - LOOKUP(AVG([Premium Amount]), -1)) / LOOKUP(AVG([Premium Amount]), -1) * 100` |
| Growth range | `WINDOW_MAX(growth) - WINDOW_MIN(growth)` |

## Headline readings
Average premium falls from 1,215.7 to 990.6 · Claims split Approved 34.24%, Pending 33.00%, Denied 32.76% · 66+ is the largest age group with 1,408 policies.

## Gap to close
The workbook contains worksheets but **no dashboard object**. Combine the best 4 to 6 worksheets into one dashboard with filters for status, claim status, policy type, gender and age group, then screenshot it for the README.
