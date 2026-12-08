-- Banking Management System
-- JOIN Queries

-- 1. Display customer name and account details

SELECT c.customer_name,
       a.account_number,
       a.account_type,
       a.balance
FROM customer c
INNER JOIN account a
ON c.customer_id = a.customer_id;

-- 2. Display customer name and loan details

SELECT c.customer_name,
       l.loan_type,
       l.loan_amount
FROM customer c
INNER JOIN loan l
ON c.customer_id = l.customer_id;