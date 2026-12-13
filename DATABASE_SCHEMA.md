# Database Schema

Database: `insurance_policy_db` (MySQL 8.0+).

```mermaid
erDiagram
    CUSTOMER_INFORMATION ||--o{ POLICY_DETAILS : "Customer ID"
    POLICY_DETAILS ||--o{ CLAIMS : "Policy ID"
    POLICY_DETAILS ||--o{ PAYMENT_HISTORY : "Policy ID"
    POLICY_DETAILS ||--|| ADDITIONAL_FIELDS : "Policy ID"
```

| Table | Primary key | Foreign key | Grain |
|---|---|---|---|
| `Customer_Information` | Customer ID | | one row per customer |
| `Policy_Details` | Policy ID | Customer ID | one row per policy |
| `Claims` | Claim ID | Policy ID | one row per claim |
| `Payment_History` | Payment ID | Policy ID | one row per payment |
| `Additional_Fields` | Policy ID | Policy ID | one row per policy |

## Join grain warning
A policy can have several claims and payments. Joining `Policy_Details` to `Claims` and `Payment_History` together multiplies rows. Aggregate each child table per policy in a CTE before joining.

## Loading the data
1. Export each Excel sheet to CSV.
2. Create tables with column names exactly as in the sheets (the queries use backticks, e.g. `` `Policy ID` ``).
3. Store dates as `DATE` (Excel exports serial numbers if the cell format is General; format as `yyyy-mm-dd` first).
4. Add primary keys and foreign keys as in the table above.
