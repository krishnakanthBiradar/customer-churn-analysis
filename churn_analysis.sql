SELECT COUNT(*) FROM telco;

DESCRIBE telco;

SELECT customer_ID,COUNT(*)
FROM telco
GROUP BY customer_ID
HAVING COUNT(*) > 1;


SET SQL_SAFE_UPDATES = 0;

UPDATE telco
SET Total_Charges = NULL
WHERE TRIM(Total_Charges) = '';

ALTER TABLE telco
MODIFY Total_Charges DECIMAL(10,2);

ALTER TABLE telco ADD tenure_group VARCHAR(20);


UPDATE telco
SET tenure_group = CASE
    WHEN tenure <= 12 THEN '0-1 year'
    WHEN tenure <= 24 THEN '1-2 years'
    WHEN tenure <= 48 THEN '2-4 years'
    ELSE '4+ years'
END;


SET SQL_SAFE_UPDATES = 1;


SELECT tenure_group, COUNT(*) AS customers
FROM telco
GROUP BY tenure_group;

SELECT churned, COUNT(*) FROM telco GROUP BY churned;


-- 1. Overall churn rate
SELECT COUNT(*) AS customers,
       SUM(churned) AS churned_customers,
       ROUND(100 * AVG(churned), 2) AS churn_rate
FROM telco;


-- 2. By contract
SELECT contract, COUNT(*) AS customers,
       ROUND(100 * AVG(churned), 2) AS churn_rate
FROM telco
GROUP BY contract
ORDER BY churn_rate DESC;

-- 3. By tenure
SELECT tenure_group, COUNT(*) AS customers,
       ROUND(100 * AVG(churned), 2) AS churn_rate
FROM telco
GROUP BY tenure_group
ORDER BY churn_rate DESC;


-- 4. By internet service and tech support
SELECT internet_service, tech_support, COUNT(*) AS customers,
       ROUND(100 * AVG(churned), 2) AS churn_rate
FROM telco
GROUP BY internet_service, tech_support
ORDER BY churn_rate DESC;


-- 5. By payment method, with revenue lost
SELECT payment_method,
       ROUND(100 * AVG(churned), 2) AS churn_rate,
       ROUND(SUM(CASE WHEN churned = 1 THEN monthly_charges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco
GROUP BY payment_method
ORDER BY churn_rate DESC;

