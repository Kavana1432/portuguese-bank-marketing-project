 CREATE DATABASE bank_marketing_project;
 
 USE bank_marketing_project;
 SELECT DATABASE();
 USE bank_marketing_priject;
 SELECT COUNT(*)
 FROM bank_marketing_data;

#TOTAL CUSTOMERS 
SELECT COUNT(*) AS total_customers
FROM bank_marketing_data;

#SUBSCRIPTION ANALYSIS
SELECT
  y AS subscription_status,
  COUNT(*) AS total_customers
FROM bank_marketing_data 
GROUP BY y;

#CALCULATE SUBSCRIPTION PERCENTAGE
SELECT
   ROUND(
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 
0 END) * 100.0 / COUNT(*),
	2
    ) AS subscription_percentage 
FROM bank_marketing_data;

#CUSTOMER AGE GROUP ANALYSIS 
SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE 'Above 55'
    END AS age_group,
    COUNT(*) AS total_customers
FROM bank_marketing_data
GROUP BY age_group
ORDER BY MIN(age);

#JOB WISE CUSTOMER ANALYSIS
SELECT
    job,
    COUNT(*) AS total_customers
FROM bank_marketing_data
GROUP BY job
ORDER BY total_customers DESC;

#SUBSCRIPTION BY JOB 
SELECT
    job,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY job
ORDER BY subscription_rate DESC;

#MARTIAL STATUS ANALYSIS 
SELECT
    marital,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed
FROM bank_marketing_data
GROUP BY marital
ORDER BY subscribed DESC;

#SUBSCRIPTION RATE BY MARTIAL STATUS 
SELECT
    marital,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY marital
ORDER BY subscription_rate DESC;

#EDUCATION WISE SUBSCRIPTION ANALYSIS 
SELECT
    education,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY education
ORDER BY subscription_rate DESC;

#HOUSING LOAN ANALYSIS 
SELECT
    housing,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY housing
ORDER BY subscription_rate DESC;

#PERSONAL LOAN ANALYSIS 
SELECT
    loan,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY loan
ORDER BY subscription_rate DESC;

# PREVIOUS CAMPAIGN OUTCOME ANALYSIS
SELECT
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY poutcome
ORDER BY subscription_rate DESC;

#CAMPAIGN CONTACT ANALYSIS 
SELECT
    campaign,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY campaign
ORDER BY campaign;

SELECT
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing_data
GROUP BY contact
ORDER BY subscription_rate DESC;



