-- 1. Display all customers
SELECT *
FROM CUSTOMER;
-- 2. Display customers from Mumbai
SELECT *
FROM CUSTOMER
WHERE CITY = 'Mumbai';
-- 3. Display customers in alphabetical order
SELECT *
FROM CUSTOMER
ORDER BY FIRST_NAME ASC;