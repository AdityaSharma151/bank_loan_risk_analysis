-- Calculating the total number of loans issued by the bank to understand the size of the loan portfolio.
SELECT
    count(*) AS total_loans
from
    loans;

-- Total amount of money loaned out by the bank in millions to understand the total exposure.
SELECT
    '$ ' || Round (sum(loan_amount) / 1000000, 0) || ' million' AS total_amount_loaned
from
    loans;

-- Avg loan amount to understand the average size of the loans being issued.
select
    '$ ' || round(avg(loan_amount), 0) as avg_loan
from
    loans;

--Analyze the distribution of loans by purpose (home, car, business, education).
SELECT
    count (loan_id) as loans_count,
    loan_purpose
from
    loans
GROUP BY
    loan_purpose
ORDER BY 
    loans_count;

--Calculate the average interest rate for each loan purpose.

SELECT round(avg(interest_rate),2) || '%' as avg_intrest,
    loan_purpose
from
    loans
GROUP BY
    loan_purpose
ORDER BY
    avg_intrest;
