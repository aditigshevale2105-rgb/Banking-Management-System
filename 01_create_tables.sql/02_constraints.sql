-- ============================================================
-- FILE    : 02_constraints.sql
-- PROJECT : Banking Management System
-- PURPOSE : Foreign Keys, UNIQUE and CHECK constraints
-- DATABASE: Oracle 10g
-- ============================================================

PROMPT ===== Adding Foreign Keys =====

-- KYC -> CUSTOMER
ALTER TABLE kyc
ADD CONSTRAINT fk_kyc_customer
FOREIGN KEY (customer_id)
REFERENCES customer(customer_id);

-- EMPLOYEE -> BRANCH
ALTER TABLE employee
ADD CONSTRAINT fk_employee_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

-- EMPLOYEE -> EMPLOYEE (Manager)
ALTER TABLE employee
ADD CONSTRAINT fk_employee_manager
FOREIGN KEY (manager_id)
REFERENCES employee(employee_id);

-- ACCOUNT -> CUSTOMER
ALTER TABLE account
ADD CONSTRAINT fk_account_customer
FOREIGN KEY (customer_id)
REFERENCES customer(customer_id);

-- ACCOUNT -> BRANCH
ALTER TABLE account
ADD CONSTRAINT fk_account_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

-- TRANSACTIONS -> ACCOUNT
ALTER TABLE transactions
ADD CONSTRAINT fk_transaction_account
FOREIGN KEY (account_id)
REFERENCES account(account_id);

-- LOAN -> CUSTOMER
ALTER TABLE loan
ADD CONSTRAINT fk_loan_customer
FOREIGN KEY (customer_id)
REFERENCES customer(customer_id);

-- LOAN -> BRANCH
ALTER TABLE loan
ADD CONSTRAINT fk_loan_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);


PROMPT ===== Adding UNIQUE Constraints =====

ALTER TABLE customer
ADD CONSTRAINT uq_customer_mobile UNIQUE (mobile);

ALTER TABLE customer
ADD CONSTRAINT uq_customer_email UNIQUE (email);

ALTER TABLE kyc
ADD CONSTRAINT uq_kyc_customer UNIQUE (customer_id);

ALTER TABLE kyc
ADD CONSTRAINT uq_kyc_pan UNIQUE (pan_number);

ALTER TABLE kyc
ADD CONSTRAINT uq_kyc_aadhaar UNIQUE (aadhaar_number);

ALTER TABLE account
ADD CONSTRAINT uq_account_number UNIQUE (account_number);


PROMPT ===== Adding CHECK Constraints =====

ALTER TABLE customer
ADD CONSTRAINT chk_customer_gender
CHECK (gender IN ('M','F','O'));

ALTER TABLE kyc
ADD CONSTRAINT chk_kyc_status
CHECK (kyc_status IN ('PENDING','VERIFIED','REJECTED'));

ALTER TABLE account
ADD CONSTRAINT chk_account_type
CHECK (account_type IN ('SAVINGS','CURRENT','SALARY'));

ALTER TABLE account
ADD CONSTRAINT chk_account_balance
CHECK (balance >= 0);

ALTER TABLE account
ADD CONSTRAINT chk_account_status
CHECK (account_status IN ('ACTIVE','INACTIVE','CLOSED'));

ALTER TABLE transactions
ADD CONSTRAINT chk_transaction_type
CHECK (transaction_type IN ('DEPOSIT','WITHDRAWAL','TRANSFER_IN','TRANSFER_OUT'));

ALTER TABLE transactions
ADD CONSTRAINT chk_transaction_amount
CHECK (amount > 0);

ALTER TABLE loan
ADD CONSTRAINT chk_loan_amount
CHECK (loan_amount > 0);

ALTER TABLE loan
ADD CONSTRAINT chk_interest_rate
CHECK (interest_rate >= 0);

ALTER TABLE loan
ADD CONSTRAINT chk_loan_status
CHECK (loan_status IN ('ACTIVE','CLOSED','PENDING'));


PROMPT ===== Verifying Constraints =====

SELECT table_name,
       constraint_name,
       constraint_type
FROM user_constraints
WHERE table_name IN
('BRANCH','CUSTOMER','KYC','EMPLOYEE',
 'ACCOUNT','TRANSACTIONS','LOAN')
ORDER BY table_name, constraint_type, constraint_name;

PROMPT ===== 02_constraints.sql completed =====