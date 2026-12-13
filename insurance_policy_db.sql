create database insurance_policy_db;

use insurance_policy_db;

show tables;

## --------------------------------------------------------------------------------------------------------------------

## KPI Question

## Q1 What is the total number of customers available in the policy database?

SELECT count(*) AS Total_Customers
FROM Customer_Information;

## Q2 What is the total number of policies issued?

select
    count(*) as Total_Policies
from Policy_Details;

## Q3 What is the total claim amount generated from all policies?

select
    sum(`Claim Amount`) as Total_Claim_Amount
from Claims;

## Q4 What is the average coverage amount per policy?

select
    avg(`Coverage Amount`) as Average_Coverage_Amount
from Policy_Details;

## Q5 What is the average premium amount collected per policy?

select
    avg(`Premium Amount`) as average_premium_amount
from Policy_Details;

## Q6 What percentage of policies are currently active?

select
    (count(case when Status = 'Active' then 1 end) * 100.0
    / count(*)) as Active_Policy_Percentage
from Policy_Details;

## Q7 How many policies are in active, lapsed, and terminated status?

select
    Status,
    count(*) as Total_Policies
from Policy_Details
group by Status;

## Q8 Which policy status has the highest number of policies?

select
    Status,
    count(*) as Total_Policies
from Policy_Details
group by Status
order by Total_Policies desc
limit 1;

## Q9 What is the ratio between active policies and inactive policies?

select
    count(case when Status = 'Active' then 1 end) as Active_Policies,
    count(case when Status in ('Lapsed', 'Terminated') then 1 end) as Inactive_Policies,
    concat(
        count(case when Status = 'Active' then 1 end),
        ':',
        count(case when Status in ('Lapsed', 'Terminated') then 1 end)
    ) as Active_Inactive_Ratio
from Policy_Details;


## Q10 Which age group has the highest number of policies?

select
    case
        when c.Age between 18 and 25 then '18-25'
        when c.Age between 26 and 35 then '26-35'
        when c.Age between 36 and 45 then '36-45'
        when c.Age between 46 and 55 then '46-55'
        else '56+'
    end as age_group,
    count(p.`Policy ID`) as total_policies
from customer_information c
join policy_details p
    on c.`Customer ID` = p.`Customer ID`
group by age_group
order by total_policies desc
limit 1;

## Q11 Identify the top three age groups by policy count.

select
    age_group,
    total_policies
from (
    select
        case
            when c.Age between 18 and 25 then '18-25'
            when c.Age between 26 and 35 then '26-35'
            when c.Age between 36 and 45 then '36-45'
            when c.Age between 46 and 55 then '46-55'
            else '56+'
        end as age_group,
        count(p.`Policy ID`) as total_policies
    from customer_information c
    join policy_details p
        on c.`Customer ID` = p.`Customer ID`
    group by age_group
) as age_summary
order by total_policies desc
limit 3;

## Q12 Which gender has the highest policy participation?

select
    c.Gender,
    count(p.`Policy ID`) as total_policies
from customer_information c
join policy_details p
    on c.`Customer ID` = p.`Customer ID`
group by c.Gender
order by total_policies desc
limit 1;

## Q13 What is the difference between male and female policy counts?

select
    abs(
        sum(case when c.Gender = 'Male' then 1 else 0 end) -
        sum(case when c.Gender = 'Female' then 1 else 0 end)
    ) as policy_count_difference
from customer_information c
join policy_details p
    on c.`Customer ID` = p.`Customer ID`;
    
## Q14 Which policy type has the maximum number of policies?

select
    `Policy Type`,
    count(`Policy ID`) as total_policies
from policy_details
group by `Policy Type`
order by total_policies desc
limit 1;

## Q15 Which policy type has the minimum number of policies?

select
    `Policy Type`,
    count(`Policy ID`) as total_policies
from policy_details
group by `Policy Type`
order by total_policies asc
limit 1;

## Q16 Compare Auto and Health policy counts.

select
    `Policy Type`,
    count(`Policy ID`) as total_policies
from policy_details
where `Policy Type` in ('Auto', 'Health')
group by `Policy Type`
order by total_policies desc;

## Q17 What is the total number of policies across all policy types?

select
    count(`Policy ID`) as total_policies
from policy_details;

## Q18 What is the average premium growth rate over all years?

select
    year(`Date of Payment`) as payment_year,
    sum(`Amount Paid`) as yearly_premium
from payment_history
group by year(`Date of Payment`)
order by payment_year;

## Q19 Is the premium growth trend increasing or decreasing over time?

with yearly_premium as (
    select
        year(`Date of Payment`) as payment_year,
        sum(`Amount Paid`) as yearly_premium
    from payment_history
    group by year(`Date of Payment`)
),
yearly_growth as (
    select
        payment_year,
        yearly_premium,
        lag(yearly_premium) over (order by payment_year) as previous_year_premium
    from yearly_premium
)
select
    payment_year,
    round(
        (yearly_premium - previous_year_premium)
        * 100.0 / previous_year_premium, 2
    ) as growth_rate,
    case
        when yearly_premium > previous_year_premium then 'Increasing'
        when yearly_premium < previous_year_premium then 'Decreasing'
        else 'No Change'
    end as growth_trend
from yearly_growth
where previous_year_premium is not null
order by payment_year;

## Q20 Calculate the difference between the highest and lowest premium growth rates.

with yearly_premium as (
    select
        year(`Date of Payment`) as payment_year,
        sum(`Amount Paid`) as yearly_premium
    from payment_history
    group by year(`Date of Payment`)
),
yearly_growth as (
    select
        payment_year,
        yearly_premium,
        lag(yearly_premium) over (order by payment_year) as previous_year_premium
    from yearly_premium
),
growth_rates as (
    select
        payment_year,
        (yearly_premium - previous_year_premium)
        * 100.0 / previous_year_premium as growth_rate
    from yearly_growth
    where previous_year_premium is not null
      and previous_year_premium <> 0
)
select
    round(max(growth_rate), 2) as highest_growth_rate,
    round(min(growth_rate), 2) as lowest_growth_rate,
    round(max(growth_rate) - min(growth_rate), 2) as growth_rate_difference
from growth_rates;

## Q21 What is the yearly trend of policies ending from 2016 to 2034?

select
    year(`Policy End Date`) as ending_year,
    count(`Policy ID`) as total_policies_ending
from policy_details
where year(`Policy End Date`) between 2016 and 2034
group by year(`Policy End Date`)
order by ending_year;

## ---------------------------------------------------------------------------------------------------------------------------------------------



















