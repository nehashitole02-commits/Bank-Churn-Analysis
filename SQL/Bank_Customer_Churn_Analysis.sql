create database Bank_Churn_Analysis;

use Bank_Churn_Analysis;

CREATE TABLE bank_churn (
    CreditScore INT,
    Geography VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    Tenure INT,
    Balance DECIMAL(15,2),
    NumOfProducts INT,
    HasCrCard INT,
    IsActiveMember INT,
    EstimatedSalary DECIMAL(15,2),
    Exited INT,
    AgeGroup VARCHAR(20),
    BalanceGroup VARCHAR(20),
    CreditScoreGroup VARCHAR(20)
);

desc bank_churn;

# Total Customers
select count(*) as Total_Customers
from bank_churn;

# Churned Customers
select count(*) as Churned_Customers
from bank_churn
where Exited = 1;

# Churn Rate
select round(avg(Exited)*100,2) as Churn_Rate
from bank_churn;

# Gender-wise Churn
select Gender, count(*) as Customers,
       sum(Exited) as Churned_Customers,
       round(avg(Exited)*100,2) as Churn_Rate
from bank_churn 
group by Gender;

# Geography wise churn
select Geography, count(*) as Cutomers,
       sum(Exited) as churned_Customers,
       round(avg(Exited)*100,2) as Churn_Rate
from bank_churn 
group by Geography
order by Churn_Rate desc;

# Age Group-wise Churn
select 
     case
         when Age <= 30 then '18-30'
         when Age <= 40 then '31-40'
         when Age <= 50 then '41-50'
         else '50+'
	end as Age_Group,
    count(*) as Customers,
    round(avg(Exited)*100,2) as Churn_Rate
from bank_churn 
group by Age_Group
order by Churn_Rate desc;

# Active vs Inactive Customer Churn
select IsActiveMember,
       count(*) as Customers,
       sum(Exited) as Churned_Customer,
       round(avg(Exited)*100,2) as Churn_Rate
from bank_churn 
group by IsActiveMember
order by Churn_Rate desc;

# Number Of Products Analysis
SELECT
    NumOfProducts,
    COUNT(*) AS Customers,
    ROUND(AVG(Exited)*100,2) AS Churn_Rate
FROM bank_churn
GROUP BY NumOfProducts
ORDER BY Churn_Rate desc;

# Top Risk Segments
select Gender,Geography,IsActiveMember,
       count(*) as Customers,
       round(avg(Exited)*100,2) as Churn_Rate
from bank_churn 
group by Gender,Geography,IsActiveMember
order by Churn_Rate desc
limit 10;

# segments with above-average churn
WITH churn_rate_cte AS
(
    SELECT
        Geography,
        ROUND(AVG(Exited)*100,2) AS Churn_Rate
    FROM bank_churn
    GROUP BY Geography
)

SELECT *
FROM churn_rate_cte
WHERE Churn_Rate >
(
    SELECT AVG(Exited)*100
    FROM bank_churn
);