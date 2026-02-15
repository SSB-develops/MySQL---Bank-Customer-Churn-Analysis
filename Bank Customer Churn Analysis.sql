/* =====================================================
   BANK CUSTOMER CHURN ANALYSIS PROJECT
   Author: Sandhya Budhavale
   Tool: MySQL
===================================================== */

/* ===============================
   1. DATABASE & TABLE CREATION
================================= */

-- Database 
CREATE DATABASE bank_churn_project;

-- Using db 
USE bank_churn_project;

-- Bank churn table
CREATE TABLE bank_churn (
    customer_id INT PRIMARY KEY,
    credit_score INT,
    geography VARCHAR(50),
    gender VARCHAR(20),
    age INT,
    tenure INT,
    balance DECIMAL(15,2),
    num_of_products INT,
    has_cr_card TINYINT,          -- 1 = Yes, 0 = No
    is_active_member TINYINT,     -- 1 = Active, 0 = Not Active
    estimated_salary DECIMAL(15,2),
    churn TINYINT                -- 1 = Churned, 0 = Retained
);

SELECT COUNT(*) FROM bank_churn; -- 10000

/* ===============================
   2. DATA CLEANING & VALIDATION
================================= */

-- Check for Null Values
SELECT 
    SUM(customer_id IS NULL) AS customer_id_nulls,
    SUM(credit_score IS NULL) AS credit_score_nulls,
    SUM(geography IS NULL) AS geography_nulls,
    SUM(age IS NULL) AS age_nulls,
    SUM(balance IS NULL) AS balance_nulls
FROM bank_churn;  

-- Check for Duplicates 
SELECT customer_id, COUNT(*)
FROM bank_churn
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Check Age Outliers
SELECT *
FROM bank_churn
WHERE age < 18 OR age > 100; 

-- Check Negative Balance
SELECT *
FROM bank_churn
WHERE balance < 0; 

-- Check Invalid Credit Score 
SELECT *
FROM bank_churn
WHERE credit_score < 300 OR credit_score > 900;

/* ===============================
   3. BASIC ANALYSIS
================================= */

-- Total Customers 
SELECT COUNT(*) AS total_customer FROM bank_churn;

-- Total Churned Customers 
SELECT SUM(churn) AS total_churn_customer FROM bank_churn;

-- Overall Churn Rate (%)
SELECT ROUND(SUM(churn)/ COUNT(*) * 100,2) AS overall_churn_rate FROM bank_churn; 

-- Average credit score of all customers
SELECT ROUND(AVG(credit_score), 2) AS average_credit_score
FROM bank_churn;

-- Customer Count by Geography
SELECT geography, COUNT(*) AS customer_count FROM bank_churn
GROUP BY geography
ORDER BY customer_count DESC;

-- Customer Count by Gender
SELECT gender,COUNT(*) AS customer_count FROM bank_churn
GROUP BY gender
ORDER BY customer_count DESC; 

-- Active vs Non-Active Customers
SELECT SUM(is_active_member) AS active_members, COUNT(*) - SUM(is_active_member) AS inactive_members 
FROM bank_churn; 

/* ===============================
   4. INTERMEDIATE ANALYSIS
================================= */

-- Churn by Geography
SELECT geography, COUNT(*) AS total_customers, SUM(churn) AS total_churned, ROUND(SUM(churn)/COUNT(*) * 100,2) AS churn_rate_percent
FROM bank_churn
GROUP BY geography
ORDER BY total_churned DESC;

-- Churn Rate by Gender
SELECT gender, COUNT(*) AS total_customers, SUM(churn) AS total_churned, ROUND(SUM(churn)/COUNT(*) * 100,2) AS churn_rate_percent
FROM bank_churn
GROUP BY gender
ORDER BY churn_rate_percent DESC; 

-- Average Age of Churned vs Retained
SELECT churn, ROUND(AVG(age),2) AS average_age FROM bank_churn
GROUP BY churn; 

-- Age Group Segmentation
SELECT 
    CASE 
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 50 THEN '30-50'
        ELSE 'Above 50'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM bank_churn
GROUP BY age_group
ORDER BY churn_rate_percent DESC;

-- Tenure vs Churn
SELECT tenure, ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent 
FROM bank_churn
GROUP BY tenure
ORDER BY tenure;

-- Product Count Impact on churn
SELECT num_of_products, COUNT(*) AS total_customers, SUM(churn) AS churned_customers,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM bank_churn 
GROUP BY num_of_products
ORDER BY num_of_products;

-- Active Member Impact on churn
SELECT 
    CASE 
        WHEN is_active_member = 0 THEN 'inactive'
        ELSE 'active'
    END AS customer_status,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM bank_churn
GROUP BY is_active_member
ORDER BY churn_rate_percent DESC; 

/* ===============================
   5. ADVANCED ANALYSIS
================================= */

-- Revenue Loss Due to Churn
SELECT SUM(balance) AS total_balance_lost
FROM bank_churn
WHERE churn = 1;

-- High-Risk Customer Identification
SELECT COUNT(*) AS high_risk_customers FROM bank_churn 
WHERE credit_score < 500 AND balance > 100000 AND age > 45 AND churn = 1;

-- Risk Segmentation Using CASE
SELECT 
	CASE 
		WHEN credit_score < 500 THEN 'High risk'
        WHEN credit_score BETWEEN 500 AND 700 THEN 'Medium risk'
        ELSE 'Low risk'
    END AS risk_groups,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent
    FROM bank_churn
    GROUP BY risk_groups
    ORDER BY churn_rate_percent;
    
-- Top 5 Customers Causing Highest Revenue Loss
SELECT customer_id, balance FROM bank_churn 
WHERE churn =1 
ORDER BY balance 
DESC LIMIT 5;    

-- Churn Trend by Tenure Group  
SELECT 
	CASE 
		WHEN tenure <= 3 THEN 'tenure 0-3'
        WHEN tenure BETWEEN 4 AND 7 THEN 'tenure 4-7'
        ELSE 'tenure 8+'
    END AS tenure_groups,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent
    FROM bank_churn
    GROUP BY tenure_groups
    ORDER BY churn_rate_percent DESC;
    
-- Rank Customers by Balance
SELECT customer_id, balance,
RANK() OVER( ORDER BY balance DESC) AS rank_num
FROM bank_churn; 

-- Percentage Contribution of Each Geography to Total Churn
SELECT geography, SUM(churn) AS geography_churn,
ROUND(SUM(churn) * 100.0 / (SELECT SUM(churn) FROM bank_churn),2) AS churn_percentage
FROM bank_churn
GROUP BY geography
ORDER BY churn_percentage DESC;

--  Customers Above Average Balance Who Churned
SELECT customer_id, balance FROM bank_churn
WHERE balance > (SELECT AVG(balance) FROM bank_churn) AND churn =1;

-- Churn Probability by Combined Factors (geography, gender and age group)
SELECT geography, gender,
    CASE 
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 50 THEN '30-50'
        ELSE 'Above 50'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM bank_churn
GROUP BY geography, gender, age_group
ORDER BY churn_rate_percent DESC;

-- Identify Potential Future Churners
SELECT customer_id AS future_churners FROM bank_churn 
WHERE churn = 0 AND credit_score <500 AND is_active_member = 0 AND tenure <3;  
 
    

