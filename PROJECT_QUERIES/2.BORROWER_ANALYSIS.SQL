-- GROUP BORROWERS INTO INCOME BRACKET AND SHOW HOW MANY FALLS IN EACH BRACKET GROUP

SELECT
    CASE
        WHEN income < 50000 then 'low income'
        WHEN income > 500000
        and income < 120000 then 'mid income'
        else 'high income'
    END as income_category,
    COUNT(distinct customer_id)
from
    customers
GROUP BY
    income_category;

--GROUP THE BORROWERS BASED ON THEIR CREDIT SCORES..

SELECT
    CASE
        WHEN credit_score < 550 then 'Poor rating'
        WHEN credit_score > 551 and credit_score < 700 then 'fair rating'
        WHEN credit_score >701 and credit_score <800 then 'good rating'
        ELSE 'excellent rating'
    END as borrowers_category,
    count(DISTINCT customer_id)
FROM
    customers
GROUP BY
borrowers_category;        

