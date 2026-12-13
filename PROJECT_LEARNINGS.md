# Project Learnings

1. **Define the metric before you compute it.** "Premium growth" meant payment totals by payment year in SQL and average premium by start year in the BI tools. The numbers differed until I documented and aligned them.
2. **Partial periods distort growth.** 2014 (11 policies) and 2021 (45 payments) produce misleading growth rates unless excluded or flagged.
3. **Filter on status before summing money.** Summing `Amount Paid` without excluding failed payments overstates cash collected.
4. **Bucket boundaries must match across tools.** SQL stopped at `56+` while Excel, Power BI and Tableau used 56-65 and 66+.
5. **Mind the join grain.** One policy can have many claims and payments; aggregate child tables before joining.
6. **Reconcile across tools.** Cross-checking SQL, `COUNTIF`, PivotTables and BI visuals caught the issues above.
7. **Ties and `LIMIT 1`.** Ranking functions show ties that `LIMIT 1` hides.
8. **Next skills to build:** `RANK()` and cohort/retention analysis in SQL, DAX time intelligence, and Tableau dashboard design.
