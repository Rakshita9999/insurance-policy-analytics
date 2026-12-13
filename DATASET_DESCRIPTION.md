# Dataset Description

Five tables, 5,000 rows each. The data appears synthetic (generated names and addresses, placeholder text in claim reasons).

## Customer Information
Customer ID, Name, Gender (Female / Male / Other), Age (18 to 85), Occupation, Marital Status, Address.

## Policy Details
Policy ID, Policy Type (Auto, Health, Life, Property), Coverage Amount, Premium Amount, Policy Start Date, Policy End Date, Payment Frequency (Monthly, Quarterly, Annually), Status (Active, Lapsed, Terminated), Customer ID.
The Excel copy also holds derived columns: Age, Gender, Age Group, Start Year, End Year, Total Claims, Approved Claims.

## Claims
Claim ID, Date of Claim, Claim Amount, Claim Status (Approved, Pending, Denied), Reason for Claim, Settlement Date, Policy ID. 1,555 settlement dates are blank and match unsettled claims.

## Payment History
Payment ID, Date of Payment (Dec 2021 to Dec 2024), Amount Paid, Payment Method (Cash, Bank Transfer, Credit Card), Payment Status (Successful 2,516 / Failed 2,484), Policy ID.

## Additional Fields
Agent ID, Renewal Status (Not Renewed 1,685 / Renewed 1,668 / Pending 1,647), Policy Discounts, Risk Score, Policy ID.

## Things to know before analysing
- 3,148 of 5,000 customers hold a policy.
- Claims reference 3,162 distinct policies; payments reference 3,158.
- Policy start years run 2014 to 2024; 2014 has only 11 policies.
- Age and Gender on the policy sheet match the customer table for all 5,000 policies.
