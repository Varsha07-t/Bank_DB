CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address TEXT,
    dob DATE
);

CREATE TABLE branches (
   branch_id SERIAL PRIMARY KEY,
   branch_name VARCHAR(100) NOT NULL,
   city VARCHAR(50) NOT NULL
);


CREATE TABLE employees (
   emp_id SERIAL PRIMARY KEY,
   name VARCHAR(100) NOT NULL,
   designation VARCHAR(50),
   branch_id INT REFERENCES branches(branch_id)
);

CREATE TABLE accounts (
   account_id SERIAL PRIMARY KEY,
   customer_id INT REFERENCES customers(customer_id),
   branch_id INT REFERENCES branches(branch_id),
   account_type VARCHAR(20) CHECK(account_type IN ('Savings','Current')),
   balance NUMERIC(12,2) DEFAULT 0
);

CREATE TABLE transactions (
   txn_id SERIAL PRIMARY KEY,
   account_id INT REFERENCES accounts(account_id),
   txn_type VARCHAR(20) CHECK(txn_type IN ('Deposit','Withdrawal','Transfer','Payment')),    amount NUMERIC(12,2) CHECK(amount > 0),
   txn_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   location VARCHAR(100),
   status VARCHAR(20) CHECK(status IN ('Success','Failed','Fraud'))
);

CREATE TABLE cards (
   card_id SERIAL PRIMARY KEY,
   customer_id INT REFERENCES customers(customer_id),
   card_type VARCHAR(20) CHECK(card_type IN ('Debit','Credit')),
   limit_amount NUMERIC(12,2),
   expiry_date DATE
);

CREATE TABLE loans (
   loan_id SERIAL PRIMARY KEY,
   customer_id INT REFERENCES customers(customer_id),
   loan_type VARCHAR(50),
   loan_amount NUMERIC(12,2),
   issue_date DATE,
   status VARCHAR(20) CHECK(status IN ('Active','Closed','Default'))
);

CREATE TABLE loan_payments (
   payment_id SERIAL PRIMARY KEY,
   loan_id INT REFERENCES loans(loan_id),
   amount NUMERIC(12,2),
   payment_date DATE
);

select * from customers;

INSERT INTO branches (branch_name, city)
VALUES
('phatak_road','mumbai'),
('jesal_park', 'mumbai'),
('golden_nest', 'mumbai'),
('raval_pada', 'pune'),
('dwaarka','delhi'),
('FC_Road', 'pune');

INSERT INTO customers (name, email, phone, address, dob) 
VALUES
('Janhvi Sharma', 'janhvi sharma.sharma@gmail.com', '9876543210', 'mumbai', '1992-05-14'),
(' rohan bihani', 'rohan.bihani@yahoo.com', '9812345678', 'Mumbai', '1995-08-21'),
('ajay singh', 'ajay.singh@gmail.com', '9123456780', 'mumbai', '1990-02-10'),
('Neha Kapoor', 'neha.kapoor@gmail.com', '9988776655', 'pune', '1998-12-01'),
('devendra rajwansh', 'devendra.rajwansh@gmail.com', ' 9123456547', 'delhi', ' 1995-12-02'),
('shree tripathi', 'shree.tripathi@gmail.com', ' 9156785746', 'pune', '2000-06-11');

select * from customers;

 INSERT INTO employees (name, designation, branch_id)
VALUES
('kritika Singh', 'Branch Manager', 1),
('tara shah', 'Cashier', 1),
('mrityunjay rajpurohit', 'Loan Officer', 2),
('arjun varma', 'Clerk', 3);

 select * from employees;

INSERT INTO accounts (customer_id, branch_id, account_type, balance) 
VALUES
(1, 1, 'Savings', 45000),
(2, 2, 'Current', 120000),
(3, 3, 'Savings', 80000),
(4, 1, 'Savings', 15000),
(4,2, 'Current', 250000),
(2,2, 'Savings', 55000);

select * from accounts;


INSERT INTO cards (customer_id, card_type, limit_amount, expiry_date) 
VALUES
(1, 'Debit', 100000, '2028-05-01'),
(2, 'Credit', 200000, '2027-10-10'),
(3, 'Debit', 50000, '2026-03-15'),
(4, 'Credit', 150000, '2029-01-01'),
(5, 'Debit',250000, '2028-06-26'),
(6, 'Debit', 150000, '2029-05-11')



INSERT INTO loans (customer_id, loan_type, loan_amount, issue_date, status)
VALUES
(1, 'Home Loan', 1500000, '2021-01-10', 'Active'),
(2, 'busines loan', 1200000, '2022-05-19', 'Active'),
(3, 'Education Loan', 400000, '2020-09-15', 'Closed'),
(4, 'Car Loan', 600000, '2023-09-20', 'Closed');

select * from loans;

INSERT INTO transactions (account_id, txn_type, amount, location, status, txn_date)
VALUES
(13, 'Deposit', 10000, 'Delhi', 'Success', '2023-05-10 10:30:00'),
(13, 'Withdrawal', 2000, 'Delhi', 'Success', '2023-05-11 14:00:00'),
(14, 'Transfer', 80000, 'Mumbai', 'Success', '2023-06-05 09:15:00'),
(14, 'Withdrawal', 120000, 'London', 'Fraud', '2023-06-05 09:45:00'), 
(15, 'Payment', 5000, 'Kolkata', 'Success', '2023-07-01 16:00:00'),
(15, 'Withdrawal', 75000, 'Kolkata', 'Success', '2023-07-02 12:00:00'),
(16, 'Transfer', 100000, 'New York', 'Fraud', '2023-07-05 01:00:00'),
(16, 'Deposit', 20000, 'Chennai', 'Success', '2023-08-10 11:20:00'),
(17, 'Withdrawal', 5000, 'Chennai', 'Success', '2023-08-12 15:45:00'),
(17, 'Transfer', 60000, 'Amritsar', 'Success', '2023-09-01 09:10:00'),
(18, 'Withdrawal', 120000, 'Dubai', 'Fraud', '2023-09-01 09:40:00');
select * from accounts;

-- High value transactions (> 1 Lakh)
SELECT txn_id, account_id, amount, location, txn_date
FROM transactions
WHERE amount > 100000;

select * from transactions where status = 'Fraud';

select * FROM customers WHERE address = 'mumbai';

select sum(balance) as total_balance from accounts;

select avg(amount) as avg_txn from transactions;

select max(loan_amount) from loans;

select  a.customer_id, count(*) as total_txns
from accounts a
join transactions t on a.account_id = t.account_id
group by a.customer_id;

Select c.name, a.account_type, a.balance
from customers c
join accounts a on c.customer_id = a.customer_id;


select c.name, count (*) as fraud_txns
from customers c 
join accounts a on c.customer_id = a.customer_id
join transactions t on a.account_id = t.account_id
where  t.status = 'Fraud'
group by c.name;


create index idx_txn_date on transactions(txn_date);

select * from customers;




