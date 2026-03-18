-- SQL script to create the NECCESSARY table
-- DATA IS LOADED INTO TABLES VIA CSV FILES




CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    age INT,
    income INT,
    employment_years INT,
    credit_score INT
);

CREATE TABLE LOANS (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    loan_amount INT,
    interest_rate DECIMAL,
    loan_term_months INT,
    loan_purpose VARCHAR(50),
    loan_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)

);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    loan_id INT,
    payment_amount INT,
    payment_date DATE,
    payment_status VARCHAR(20),
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
