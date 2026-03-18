--ADVANCE ANALYSIS--
--1.calculate the total loan exposure per customer

SELECT 
    SUM(loan_amount*interest_rate* loan_term_months) as total_loan,
    customer_id
FROM loans
GROUP BY
    customer_id;

--2. RANK borrowers based on total aloan amount using window function


WITH Total_amount AS (
SELECT 
    ROUND(SUM(loan_amount*interest_rate* loan_term_months),2) as total_loan,
    customer_id
FROM loans
GROUP BY
customer_id
)
SELECT total_loan,
       customer_id,
    DENSE_RANK() OVER(ORDER BY total_loan DESC) as loan_rank
    from Total_amount;


--3. Calculate the running total of loan amounts issued by the bank over time.

SELECT 
    SUM(loan_amount)
OVER
     (ORDER BY customer_id) 
as 
    running_total,
    customer_id
from 
    loans;

--4. Identify customers with multiple active loans.

SELECT 
    count(loan_id) 
AS
    loan_count,
    customer_id
FROM
    LOANS
GROUP BY
    customer_id
HAVING
    count(loan_id)>1;

--5. DISPLAY BORROWERS HAVING LOAN AMOUNT GREATER THAN AVG LOAN AMOUNT
SELECT
    customer_id,
    SUM(loan_amount) AS total_loan
FROM
    loans
GROUP BY
    customer_id
HAVING
    SUM(loan_amount) > (
        SELECT
            AVG(loan_amount)
        FROM
            loans
    );
