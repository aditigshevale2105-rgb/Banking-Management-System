-- ============================================================
-- FILE    : 03_insert_data.sql
-- PROJECT : Banking Management System
-- PURPOSE : Insert sample banking data
-- DATABASE: Oracle 10g
-- ============================================================

PROMPT ===== Inserting BRANCH data =====

INSERT INTO branch
(branch_id, branch_name, city, address, phone)
VALUES
(seq_branch.NEXTVAL, 'Vashi Branch', 'Navi Mumbai',
 'Sector 17, Vashi', '9876543210');

INSERT INTO branch
(branch_id, branch_name, city, address, phone)
VALUES
(seq_branch.NEXTVAL, 'Andheri Branch', 'Mumbai',
 'Andheri East', '9876543211');

INSERT INTO branch
(branch_id, branch_name, city, address, phone)
VALUES
(seq_branch.NEXTVAL, 'Thane Branch', 'Thane',
 'Naupada, Thane', '9876543212');

INSERT INTO branch
(branch_id, branch_name, city, address, phone)
VALUES
(seq_branch.NEXTVAL, 'Pune Branch', 'Pune',
 'Shivaji Nagar, Pune', '9876543213');

INSERT INTO branch
(branch_id, branch_name, city, address, phone)
VALUES
(seq_branch.NEXTVAL, 'Nashik Branch', 'Nashik',
 'College Road, Nashik', '9876543214');


PROMPT ===== Inserting CUSTOMER data =====

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Rahul Patil',
 TO_DATE('15-05-1995','DD-MM-YYYY'), 'M',
 '9000000001', 'rahul.patil@example.com',
 'Sector 10, Vashi', 'Navi Mumbai');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Priya Sharma',
 TO_DATE('20-08-1997','DD-MM-YYYY'), 'F',
 '9000000002', 'priya.sharma@example.com',
 'Andheri East', 'Mumbai');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Amit Joshi',
 TO_DATE('10-01-1992','DD-MM-YYYY'), 'M',
 '9000000003', 'amit.joshi@example.com',
 'Naupada', 'Thane');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Sneha Kulkarni',
 TO_DATE('12-11-1998','DD-MM-YYYY'), 'F',
 '9000000004', 'sneha.k@example.com',
 'Shivaji Nagar', 'Pune');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Karan More',
 TO_DATE('05-03-1994','DD-MM-YYYY'), 'M',
 '9000000005', 'karan.more@example.com',
 'College Road', 'Nashik');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Neha Deshmukh',
 TO_DATE('25-07-1996','DD-MM-YYYY'), 'F',
 '9000000006', 'neha.d@example.com',
 'Vashi Sector 17', 'Navi Mumbai');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Rohan Shah',
 TO_DATE('18-02-1991','DD-MM-YYYY'), 'M',
 '9000000007', 'rohan.shah@example.com',
 'Powai', 'Mumbai');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Pooja Mehta',
 TO_DATE('30-09-1999','DD-MM-YYYY'), 'F',
 '9000000008', 'pooja.mehta@example.com',
 'Kothrud', 'Pune');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Suresh Pawar',
 TO_DATE('22-06-1988','DD-MM-YYYY'), 'M',
 '9000000009', 'suresh.pawar@example.com',
 'Ghodbunder Road', 'Thane');

INSERT INTO customer
(customer_id, customer_name, date_of_birth, gender,
 mobile, email, address, city)
VALUES
(seq_customer.NEXTVAL, 'Anjali Singh',
 TO_DATE('14-12-1993','DD-MM-YYYY'), 'F',
 '9000000010', 'anjali.singh@example.com',
 'Gangapur Road', 'Nashik');


PROMPT ===== Inserting KYC data =====

INSERT INTO kyc
(kyc_id, customer_id, pan_number, aadhaar_number,
 kyc_status, verification_date)
SELECT seq_kyc.NEXTVAL, customer_id,
       'ABCDE' || SUBSTR(customer_id, 2, 5),
       '100000000000' || SUBSTR(customer_id, 2, 1),
       'VERIFIED',
       SYSDATE
FROM customer
WHERE customer_id IN (1001,1002,1003,1004,1005);


PROMPT ===== Inserting EMPLOYEE data =====

INSERT INTO employee
(employee_id, employee_name, branch_id, designation, salary)
VALUES
(seq_employee.NEXTVAL, 'Vijay Desai', 101,
 'Branch Manager', 75000);

INSERT INTO employee
(employee_id, employee_name, branch_id, designation, salary)
VALUES
(seq_employee.NEXTVAL, 'Meena Joshi', 102,
 'Branch Manager', 72000);

INSERT INTO employee
(employee_id, employee_name, branch_id, designation, salary)
VALUES
(seq_employee.NEXTVAL, 'Aakash Patil', 103,
 'Branch Manager', 70000);

INSERT INTO employee
(employee_id, employee_name, branch_id, designation, salary)
VALUES
(seq_employee.NEXTVAL, 'Riya Shah', 104,
 'Branch Manager', 68000);

INSERT INTO employee
(employee_id, employee_name, branch_id, designation, salary)
VALUES
(seq_employee.NEXTVAL, 'Nitin More', 105,
 'Branch Manager', 65000);


PROMPT ===== Inserting ACCOUNT data =====

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1001, 101, 'SAVINGS',
 '1000000000000001', 50000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1002, 102, 'SAVINGS',
 '1000000000000002', 75000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1003, 103, 'CURRENT',
 '1000000000000003', 120000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1004, 104, 'SAVINGS',
 '1000000000000004', 90000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1005, 105, 'SALARY',
 '1000000000000005', 60000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1006, 101, 'SAVINGS',
 '1000000000000006', 45000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1007, 102, 'CURRENT',
 '1000000000000007', 150000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1008, 104, 'SAVINGS',
 '1000000000000008', 80000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1009, 103, 'SAVINGS',
 '1000000000000009', 55000);

INSERT INTO account
(account_id, customer_id, branch_id, account_type,
 account_number, balance)
VALUES
(seq_account.NEXTVAL, 1010, 105, 'SAVINGS',
 '1000000000000010', 95000);


PROMPT ===== Inserting TRANSACTION data =====

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4001, 'DEPOSIT', 10000,
 'Cash deposit');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4001, 'WITHDRAWAL', 5000,
 'ATM withdrawal');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4002, 'DEPOSIT', 20000,
 'Salary credit');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4002, 'WITHDRAWAL', 3000,
 'ATM withdrawal');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4003, 'DEPOSIT', 50000,
 'Business deposit');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4004, 'WITHDRAWAL', 10000,
 'Cash withdrawal');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4005, 'DEPOSIT', 15000,
 'Salary credit');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4006, 'DEPOSIT', 12000,
 'Cash deposit');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4007, 'WITHDRAWAL', 25000,
 'ATM withdrawal');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, description)
VALUES
(seq_transaction.NEXTVAL, 4008, 'DEPOSIT', 18000,
 'Online transfer');


PROMPT ===== Inserting LOAN data =====

INSERT INTO loan
(loan_id, customer_id, branch_id, loan_type,
 loan_amount, interest_rate, loan_status)
VALUES
(seq_loan.NEXTVAL, 1001, 101, 'HOME',
 500000, 8.50, 'ACTIVE');

INSERT INTO loan
(loan_id, customer_id, branch_id, loan_type,
 loan_amount, interest_rate, loan_status)
VALUES
(seq_loan.NEXTVAL, 1002, 102, 'PERSONAL',
 200000, 11.50, 'ACTIVE');

INSERT INTO loan
(loan_id, customer_id, branch_id, loan_type,
 loan_amount, interest_rate, loan_status)
VALUES
(seq_loan.NEXTVAL, 1003, 103, 'BUSINESS',
 800000, 9.50, 'ACTIVE');

INSERT INTO loan
(loan_id, customer_id, branch_id, loan_type,
 loan_amount, interest_rate, loan_status)
VALUES
(seq_loan.NEXTVAL, 1004, 104, 'EDUCATION',
 300000, 7.50, 'ACTIVE');

INSERT INTO loan
(loan_id, customer_id, branch_id, loan_type,
 loan_amount, interest_rate, loan_status)
VALUES
(seq_loan.NEXTVAL, 1005, 105, 'CAR',
 400000, 9.00, 'PENDING');


PROMPT ===== Committing Data =====

COMMIT;

PROMPT ===== Verification =====

SELECT COUNT(*) AS TOTAL_BRANCHES
FROM branch;

SELECT COUNT(*) AS TOTAL_CUSTOMERS
FROM customer;

SELECT COUNT(*) AS TOTAL_KYC
FROM kyc;

SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM employee;

SELECT COUNT(*) AS TOTAL_ACCOUNTS
FROM account;

SELECT COUNT(*) AS TOTAL_TRANSACTIONS
FROM transactions;

SELECT COUNT(*) AS TOTAL_LOANS
FROM loan;

PROMPT ===== 03_insert_data.sql completed =====