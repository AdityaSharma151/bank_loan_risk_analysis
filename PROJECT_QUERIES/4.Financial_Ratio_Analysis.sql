-- SECTION-4: FINANCIAL RATIO ANALYSIS

--1. Calculate the loan to income ratio for each borrower to evaluate borrowing risk.

SELECT
     (l.loan_amount/c.income)
AS  
    income_ratio,
    c.customer_id
FROM 
    customers c
INNER JOIN
    loans l 
ON c.customer_id = l.customer_id;


--2.Identify borrowers whose loan-to-income ratio exceeds 0.5, indicating higher financial risk.

WITH loan_borrowrs as(
SELECT
   Round(l.loan_amount::DECIMAL(10,2) / c.income,2)
AS  
    income_ratio,
    c.customer_id
FROM 
    customers c
INNER JOIN
    loans l 
ON c.customer_id = l.customer_id
)
SELECT income_ratio,
        customer_id,
    CASE
        WHEN income_ratio >0.5 THEN 'high risk'
        else 'less-risk'
    END as loan_risk
FROM    
    loan_borrowrs;    


--3. Calculate the avg loan-to-income ratio by loan purpose/

SELECT 
   ROUND(AVG(l.loan_amount/c.income),2)
AS  
    loan_income,
    l.loan_purpose
FROM
    customers c
INNER JOIN
    loans l
ON
    c.customer_id = l.customer_id 
GROUP BY
    loan_purpose;


--4. Classify borrowers into risk levels based on credit score and loan-to-income ratio

WITH loan_borrowrs as(
SELECT
   Round(l.loan_amount::DECIMAL(10,2) / c.income,2)
AS  
    income_ratio,
    c.customer_id,
    c.credit_score
FROM 
    customers c
INNER JOIN
    loans l 
ON c.customer_id = l.customer_id
)
SELECT income_ratio,
        customer_id,
        credit_score,
    CASE
        WHEN income_ratio >0.5 and credit_score <700 THEN 'high risk'
        else 'less-risk'
    END as loan_risk
FROM    
    loan_borrowrs;    

--5. Find the percent contribution of each loan purpose to the total loan portfolio


SELECT 
    loan_purpose,
   ROUND (100.0 * SUM(loan_amount) / (SELECT SUM(loan_amount) FROM loans),2) AS percentage
FROM loans
GROUP BY loan_purpose;

--METHOD 2 USING CTE and cross join

WITH total AS(
SELECT sum(loan_amount)
AS
    total_amount
FROM
    loans
)
SELECT 
    l.loan_purpose,
    100.0 * SUM(l.loan_amount) / t.total_amount AS percentage
FROM loans l
CROSS JOIN total t
GROUP BY l.loan_purpose, t.total_amount;
