-- =====================================================================
-- FILE      : 01_create_tables.sql
-- PROJECT   : Banking Management System
-- DATABASE  : Oracle Database 10g
-- PURPOSE   : Creates sequences (for auto-numbering IDs) and the
--             7 core tables: BRANCH, CUSTOMER, KYC, EMPLOYEE,
--             ACCOUNT, TRANSACTIONS, LOAN.
-- DESIGN    : This file defines columns, data types, NOT NULL,
--             DEFAULT values and PRIMARY KEYS.
--             Foreign keys, UNIQUE and CHECK rules are added in
--             02_constraints.sql.
-- RUN ORDER : 1 of 13  (safe to re-run: it drops old objects first)
-- =====================================================================

PROMPT ===== Step 1: Dropping old tables and sequences (if any) =====

-- Oracle 10g has no "DROP TABLE IF EXISTS", so we loop over the data
-- dictionary and drop only the objects that really exist.
BEGIN
  FOR t IN (SELECT table_name
              FROM user_tables
             WHERE table_name IN ('TRANSACTIONS', 'LOAN', 'ACCOUNT',
                                  'EMPLOYEE', 'KYC', 'CUSTOMER', 'BRANCH'))
  LOOP
    EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name
                      || ' CASCADE CONSTRAINTS PURGE';
  END LOOP;

  FOR s IN (SELECT sequence_name
              FROM user_sequences
             WHERE sequence_name IN ('SEQ_BRANCH', 'SEQ_CUSTOMER', 'SEQ_KYC',
                                     'SEQ_EMPLOYEE', 'SEQ_ACCOUNT',
                                     'SEQ_TRANSACTION', 'SEQ_LOAN'))
  LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || s.sequence_name;
  END LOOP;
END;
/

PROMPT ===== Step 2: Creating sequences =====

-- A sequence is a number generator. Each call to NEXTVAL gives the next
-- number. Oracle 10g has no auto-increment column, so we use these.
-- Different starting numbers make IDs easy to recognise in query output.
CREATE SEQUENCE seq_branch      START WITH 101    INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_customer    START WITH 1001   INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_kyc         START WITH 2001   INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_employee    START WITH 3001   INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_account     START WITH 4001   INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_transaction START WITH 100001 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_loan        START WITH 7001   INCREMENT BY 1 NOCACHE NOCYCLE;

PROMPT ===== Step 3: Creating tables =====

-- ---------------------------------------------------------------------
-- 1. BRANCH : physical bank branches
-- ---------------------------------------------------------------------
CREATE TABLE branch (
  branch_id    NUMBER(5)      NOT NULL,
  branch_name  VARCHAR2(100)  NOT NULL,
  city         VARCHAR2(50)   NOT NULL,
  address      VARCHAR2(200),
  phone        VARCHAR2(15),
  CONSTRAINT pk_branch PRIMARY KEY (branch_id)
);

-- ---------------------------------------------------------------------
-- 2. CUSTOMER : people who bank with us
--    created_date defaults to today; modified_date is maintained by a
--    trigger later (12_triggers.sql).
-- ---------------------------------------------------------------------
CREATE TABLE customer (
  customer_id    NUMBER(10)     NOT NULL,
  customer_name  VARCHAR2(100)  NOT NULL,
  date_of_birth  DATE           NOT NULL,
  gender         CHAR(1)        NOT NULL,
  mobile         VARCHAR2(10)   NOT NULL,
  email          VARCHAR2(100),
  address        VARCHAR2(200),
  city           VARCHAR2(50),
  created_date   DATE           DEFAULT SYSDATE NOT NULL,
  modified_date  DATE,
  CONSTRAINT pk_customer PRIMARY KEY (customer_id)
);

-- ---------------------------------------------------------------------
-- 3. KYC : Know Your Customer verification (sample/dummy numbers only)
-- ---------------------------------------------------------------------
CREATE TABLE kyc (
  kyc_id             NUMBER(10)    NOT NULL,
  customer_id        NUMBER(10)    NOT NULL,
  pan_number         VARCHAR2(10)  NOT NULL,
  aadhaar_number     VARCHAR2(12)  NOT NULL,
  kyc_status         VARCHAR2(10)  DEFAULT 'PENDING' NOT NULL,
  verification_date  DATE,
  CONSTRAINT pk_kyc PRIMARY KEY (kyc_id)
);

-- ---------------------------------------------------------------------
-- 4. EMPLOYEE : bank staff
--    manager_id is an extra column (not in your list) so that an
--    employee can point to another employee. It lets us practise a
--    SELF JOIN in 05_joins.sql.
-- ---------------------------------------------------------------------
CREATE TABLE employee (
  employee_id    NUMBER(10)     NOT NULL,
  employee_name  VARCHAR2(100)  NOT NULL,
  branch_id      NUMBER(5)      NOT NULL,
  designation    VARCHAR2(50)   NOT NULL,
  salary         NUMBER(10,2)   NOT NULL,
  joining_date   DATE           DEFAULT SYSDATE NOT NULL,
  manager_id     NUMBER(10),
  CONSTRAINT pk_employee PRIMARY KEY (employee_id)
);

-- ---------------------------------------------------------------------
-- 5. ACCOUNT : bank accounts owned by customers
--    balance starts at 0 and status starts as ACTIVE.
-- ---------------------------------------------------------------------
CREATE TABLE account (
  account_id      NUMBER(10)     NOT NULL,
  customer_id     NUMBER(10)     NOT NULL,
  branch_id       NUMBER(5)      NOT NULL,
  account_type    VARCHAR2(15)   NOT NULL,
  account_number  VARCHAR2(16)   NOT NULL,
  opening_date    DATE           DEFAULT SYSDATE NOT NULL,
  balance         NUMBER(15,2)   DEFAULT 0 NOT NULL,
  account_status  VARCHAR2(10)   DEFAULT 'ACTIVE' NOT NULL,
  modified_date   DATE,
  CONSTRAINT pk_account PRIMARY KEY (account_id)
);

-- ---------------------------------------------------------------------
-- 6. TRANSACTIONS : every deposit, withdrawal and transfer leg
--    (named TRANSACTIONS because TRANSACTION is a keyword-like word)
-- ---------------------------------------------------------------------
CREATE TABLE transactions (
  transaction_id    NUMBER(12)     NOT NULL,
  account_id        NUMBER(10)     NOT NULL,
  transaction_type  VARCHAR2(15)   NOT NULL,
  amount            NUMBER(15,2)   NOT NULL,
  transaction_date  DATE           DEFAULT SYSDATE NOT NULL,
  description       VARCHAR2(200),
  CONSTRAINT pk_transactions PRIMARY KEY (transaction_id)
);

-- ---------------------------------------------------------------------
-- 7. LOAN : loans given to customers by a branch
-- ---------------------------------------------------------------------
CREATE TABLE loan (
  loan_id        NUMBER(10)    NOT NULL,
  customer_id    NUMBER(10)    NOT NULL,
  branch_id      NUMBER(5)     NOT NULL,
  loan_type      VARCHAR2(20)  NOT NULL,
  loan_amount    NUMBER(15,2)  NOT NULL,
  interest_rate  NUMBER(5,2)   NOT NULL,
  loan_date      DATE          DEFAULT SYSDATE NOT NULL,
  loan_status    VARCHAR2(10)  DEFAULT 'ACTIVE' NOT NULL,
  CONSTRAINT pk_loan PRIMARY KEY (loan_id)
);

PROMPT ===== Step 4: Verifying what we created =====

-- Tables created in this schema
SELECT table_name
  FROM user_tables
 WHERE table_name NOT LIKE 'BIN$%'
 ORDER BY table_name;

-- Sequences created in this schema
SELECT sequence_name, min_value AS starts_at
  FROM user_sequences
 ORDER BY sequence_name;

-- Primary keys created in this schema
SELECT table_name, constraint_name
  FROM user_constraints
 WHERE constraint_type = 'P'
 ORDER BY table_name;

-- Structure of one table (works in SQL*Plus and SQL Developer)
DESC account

PROMPT ===== 01_create_tables.sql completed =====