--LOAN RISK ANALYSIS---


--1. CALCULATING THE OVERALL LOAN DEFAULT RATE (we will include late payers too..).

WITH total_pays AS (
    SELECT COUNT(loan_id) AS total_loans
    FROM payments
)

SELECT
    Round((COUNT(loan_id)::decimal / MAX(total_loans)),2) * 100 AS default_rate
FROM payments
CROSS JOIN total_pays
WHERE payment_status IN ('Missed', 'Late');

--METHOD 2  used window function over as it allows us to calculate without collapsing rows

WITH payment_classification AS (
    SELECT
        CASE
            WHEN payment_status IN ('Missed','Late')
            THEN 'DEFAULTERS'
            ELSE 'NON-DEFAULTERS'
        END AS borrower_category
    FROM payments
)

SELECT
    borrower_category,
    COUNT(*) AS total_loans,
    ROUND(
        COUNT(*)::decimal /
        SUM(COUNT(*)) OVER () * 100,
        2
    ) AS percentage
FROM payment_classification
GROUP BY borrower_category;

-- 2. CALCULATE THE AVG INCOME OF DEFAULTERS VS NON-DEFAULTERS

WITH LOAN_CATEGORY_INCOME AS(
SELECT
     l.loan_id,
     c.income,
        CASE
            WHEN p.payment_status IN ('Missed','Late')
            THEN 'DEFAULTERS'
            ELSE 'NON-DEFAULTERS'
        END AS borrower_category
FROM loans l INNER JOIN payments p ON l.loan_id = p.loan_id INNER JOIN customers c ON c.customer_id = l.customer_id
)
SELECT
    borrower_category,
    round(avg(income),2)
    from LOAN_CATEGORY_INCOME
    GROUP BY borrower_category
    ;
  
--3 Calculate the default rate for each loan purpose to determine which loan types are riskier.


WITH loan_category AS (
    SELECT
        l.loan_id,
        l.loan_purpose,
        CASE
            WHEN p.payment_status IN ('Missed','Late')
            THEN 1
            ELSE 0
        END AS is_defaulter
    FROM loans l
    JOIN payments p
        ON l.loan_id = p.loan_id
)

SELECT
    loan_purpose,
   round(SUM(is_defaulter)::decimal / COUNT(*) * 100,2) AS default_rate
FROM loan_category
GROUP BY loan_purpose;

-- WITHOUT CASE A SIMPLER APPROACH

SELECT
    l.loan_purpose,
    ROUND(
        COUNT(DISTINCT l.loan_id) FILTER (WHERE p.payment_status IN ('Late','Missed'))::decimal
        /
        COUNT(DISTINCT l.loan_id) * 100,
        2
    ) AS default_rate
FROM loans l
JOIN payments p
    ON l.loan_id = p.loan_id
GROUP BY l.loan_purpose;

--4 Calculate the average loan amount for defaulters vs non-defaulters.

WITH borrower_category AS(
SELECT 
    CASE
        WHEN p.payment_status IN ('Missed','Late') THEN 'Defaulters'
        ELSE 'Non Defaulters'
    END as loan_category,
    l.loan_amount
FROM 
    loans l INNER JOIN payments p
ON
     l.loan_id = p.loan_id
)

SELECT loan_category,
      round(avg(loan_amount),2) as avg_loan_taken
FROM 
    borrower_category 
GROUP BY
    loan_category;    

--5 Compare the average credit score of defaulters vs non-defaulters
WITH borrower_category AS(
SELECT 
    CASE
        WHEN p.payment_status IN ('Missed','Late') THEN 'Defaulters'
        ELSE 'Non Defaulters'
    END as loan_category,
    c.credit_score
FROM 
    loans l INNER JOIN payments p
ON
     l.loan_id = p.loan_id
INNER JOIN customers c 
ON 
    c.customer_id = l.customer_id
)

SELECT loan_category,
      round(avg(credit_score),2) as avg_credit_Score
FROM 
    borrower_category 
GROUP BY
    loan_category; 