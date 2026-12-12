-- SHOW DATABASES;

CREATE DATABASE BankingDB;

USE BankingDB;

-- DOUBLE CLICK KARKE BHI USE KAR SKTE HAI

-- DataTypes :
-- cloud or aws , mysql official documentation
-- 1. Tiny int
-- 2. Small Int
-- 3. Big Int

CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

DESCRIBE Customers;

SELECT * FROM Customers;

-- INSERT (CustomerID) VALUES INTO Customers ;

CREATE TABLE Accounts (
	AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

DESC Accounts;

CREATE TABLE Transactions (
	TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

DESC Transactions;

CREATE TABLE Branches (
	BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

DESC Branches;

CREATE TABLE AccountBranches (
	AssignmentDate DATE
);

CREATE TABLE Loans (
	LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

DESCRIBE Customers;

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (BALANCE >= 1000);

DESCRIBE Accounts;

DROP TABLE Accountbranches;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Accounts
ADD CONSTRAINT PK_AccountID PRIMARY KEY(AccountID);

Desc Accounts;

ALTER TABLE customers
MODIFY FirstName VARCHAR(50) NOT NULL;

DESC customers;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE(Email);

ALTER TABLE Branches   -- yeh hamri mistake thi 
MODIFY BranchID VARCHAR(100) PRIMARY KEY;

ALTER TABLE Accounts  -- wrong
ADD BranchID VARCHAR(100);

ALTER TABLE Accounts DROP COLUMN BranchID;

ALTER TABLE Accounts
ADD CONSTRAINT FK_BranchID
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

DESC Branches;
DESC accounts;
DESC Transactions;

ALTER TABLE Transactions
MODIFY TransactionID INT PRIMARY KEY;

-- OR

-- ALTER TABLE Transactions
-- ADD CONSTRAINT PK_Transactions
-- PRIMARY KEY (TransactionID);

ALTER TABLE transactions
ADD AccountID INT;

ALTER TABLE Transactions
ADD CONSTRAINT FK_AccountID
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

-- HOW TO CHECK IF WHAT IS THE CONSTRAINT NAME AND ITS TYPE
SELECT
	CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'bankingdb'
AND TABLE_NAME = 'Accounts';

DESC Loans;

ALTER TABLE loans
ADD CONSTRAINT PK_LoanID
PRIMARY KEY (LoanID);

ALTER TABLE Loans
ADD customerID INT;

ALTER TABLE Accounts DROP FOREIGN KEY FK_CustomerID;  -- shyd mene galti kari thi 

ALTER TABLE Accounts
DROP COLUMN CustomerID;

ALTER TABLE Loans
ADD CONSTRAINT FK_CustomerID
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

-- Normalization and Denormalization important for interviews :
-- Normalization process of removing duplicate
-- divide large table into smaller table

INSERT INTO Customers 
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Customers
VALUES
(102,'Ketan','Tiwari','ketan@gmail.com','8838938284','2026-08-04','2000-06-22');

INSERT INTO Customers
VALUES
(105,'Pranav','Roy','pranav@gmail.com','9876549125','2026-07-23','2002-01-05');


SELECT * FROM Customers;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

SELECT * FROM Accounts;

INSERT INTO Customers 
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(103,'Neha','Singh','neha@gmail.com','9277476727','2026-08-03','1992-07-03'),
(104,'Mukul','Jha','mukul@gmail.com','7929267534','2025-02-01','1995-11-06');

UPDATE customers 
SET 
    AccountCreationDate = '2025-06-29'
WHERE
    CustomerID = '101';   -- without this condition sab me update hojata
    
SELECT * FROM branches;

INSERT INTO branches 
(BranchID, BranchName, BranchAddress, BranchPhone) 
VALUES 
(201, 'Principal Branch','Bajaj Nager',654321),
(202, 'Gulshan Branch','Dharampeth',543289),
(203, 'Dhantoli Branch','Sitabuldi',876549);

SELECT * FROM Loans;

INSERT INTO Loans 
(loanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID) 
VALUES
('20261239','150000.45', '00004.00', '2026-05-09', '2027-05-09', 102),
('20241235','10000000.34', '00005.00', '2024-10-02', '2034-10-02', 101),
('20261236','800000.21', '00003.00', '2026-02-04', '2027-02-04', 103),
('20261237','500000.64', '00002.00', '2026-01-29', '2028-01-29', 105),
('20261238','25000.12', '00001.00', '2026-03-02', '2026-8-02', 104);

SELECT * FROM Transactions;

INSERT INTO Transactions 
(TransactionID,TransactionDate,Amount,TransactionType,AccountID) 
VALUES
(1001,'2026-08-04', 15000, 'Withdrawal',201);

INSERT INTO Transactions (TransactionID, TransactionDate, Amount, TransactionType, AccountID) 
VALUES
(1002, '2026-08-04', 20000, 'Deposit', 201),
(1003, '2026-08-05', 12000, 'Withdrawal', 202),
(1004, '2026-08-05', 16000, 'Deposit', 203),
(1005, '2026-08-06', 13000, 'Withdrawal', 204);


SELECT * FROM customers;
SELECT * FROM Loans;
SELECT * FROM Transactions; 
SELECT * FROM Accounts;
SELECT * FROM Branches;

UPDATE Accounts 
SET 
    BranchID = '201'
WHERE
    AccountID = '201';
    
UPDATE Accounts 
SET 
    BranchID = '202'
WHERE
    AccountID = '202';
    
UPDATE Accounts 
SET 
    BranchID = '203'
WHERE
    AccountID = '203';
    
UPDATE Accounts 
SET 
    BranchID = '202'
WHERE
    AccountID = '204';
    
UPDATE Accounts 
SET 
    BranchID = '201'
WHERE
    AccountID = '205';

INSERT INTO accounts(AccountID, AccountType, Balance, CustomerID) VALUES
(202,'Current',50000,102),
(203,'Savings',45000,103),
(204,'Current',35000,104),
(205,'Savings',60000,105);

UPDATE Accounts
SET Balance = 80000
WHERE CustomerId = 101;

UPDATE Accounts
SET Balance = balance + 2000
WHERE CustomerId = 101;

UPDATE Customers
SET 
	email = 'rahulsharma@gmail.com',
    phone = '7854321045'
WHERE 
	CustomerId = 101;
    
SELECT 
    customerID, firstname,phone
FROM
    Customers;

SELECT * FROM Accounts
WHERE AccountType != 'Savings';


SELECT * FROM Accounts
WHERE Balance <= 50000;

SELECT * FROM Accounts
WHERE AccountType = 'Savings' OR Balance > 50000;


-- In Operator  01-07-26 ke baad
SELECT firstname, lastname, accountcreationdate
FROM Customers
WHERE AccountcreationDate > '2026-07-01';

-- Multiple customers by phone numbers using IN operator

SELECT * FROM Customers;

SELECT firstname,lastname,phone
FROM Customers
WHERE Phone IN (7854321045,9277476727,9876549125);

SELECT firstname,lastname,phone
FROM Customers
WHERE Phone = '7854321045' OR Phone = '9277476727' OR Phone = '9876549125';

-- BETWEEN OPERATOR

SELECT * FROM Accounts;

SELECT CustomerID, AccountType, Balance 
FROM Accounts
WHERE BALANCE BETWEEN '20000' AND '50000';  -- the values specified in range are included in the result

SELECT CustomerID, AccountType, Balance 
FROM Accounts
WHERE BALANCE >= 20000 AND BALANCE <= 50000;   -- using comparison operators 

-- LIKE OPERATOR : Used for pattern matching, % matches any number of charcater and even zero characters, _ matches only one character

SELECT * FROM Customers;

SELECT * 
FROM Customers 
WHERE FirstName LIKE 'K%';

SELECT * FROM Accounts;

SELECT * 
FROM Accounts
WHERE AccountType LIKE 'S%';

SELECT * 
FROM Customers 
WHERE FirstName LIKE 'K%';

-- Find all customers whose lastname ends with letter 'a' :

SELECT * 
FROM Customers 
WHERE LastName LIKE '%a';

-- Find all customers whose last name has exactly 3 chracters, not that much used
SELECT * 
FROM Customers
WHERE LastName LIKE '___';

-- Order By Clause :
-- sort accounts table according to customer balance.
SELECT customerID,Balance
FROM Accounts
ORDER BY Balance;

-- sort the branches table according to the branch name
SELECT BranchID, BranchName 
FROM Branches
ORDER BY BranchName;

-- sort accounts table according to customer balance from highest to lowest
SELECT accountID, Balance
FROM Accounts
ORDER BY Balance DESC;

-- SORTING ACCORDING TO MULTIPLE COLUMNS:
-- Sort accounts table according to the accounttype and balance
SELECT CustomerID,AccountID,AccountType, Balance
FROM Accounts
ORDER BY AccountType DESC, Balance DESC;

-- LIMIT AND OFFSET PAGINATION : DISTINCT

-- Different types of accounts 

SELECT DISTINCT AccountType
FROM Accounts;

SELECT * FROM Transactions;

SELECT DISTINCT TransactionType, AccountID
FROM Transactions;

SELECT * 
FROM TRANSACTIONS
LIMIT 2;

-- OFFSET skip karta hai rows it works with limit
SELECT * 
FROM Customers
LIMIT 2 OFFSET 2;

SELECT customerID,Balance 
FROM Accounts
ORDER BY BALANCE DESC
LIMIT 1 OFFSET 2;

-- OR
SELECT customerID,Balance
FROM Accounts
ORDER BY BALANCE DESC
LIMIT 2,1;   -- HERE 2 specifies the rows to skip and 1 specifies no. of rows to return

SELECT * FROM Accounts;

SELECT * FROM customers;

INSERT INTO Customers
(CustomerID,FirstName,LastName,Email,Phone,AccountCreationDate,DateOfBirth)
VALUES
(106,'Priya','Patil','priya@gmail.com',NULL,'2026-08-01','2020-08-03'),
(107,'Amit','Verma','amit@gmail.com','7865433562','2026-08-03','2020-07-02'),
(108,'Sneha','Kulkarni','sneha@gmail.com',NULL,'2026-05-01','2020-10-03'),
(109,'Abhijeet','Sirsat','abhi@gmail.com',NULL,'2026-08-01','2020-08-03');

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Phone IS NOT NULL;

SELECT * FROM Accounts;

SELECT * FROM Branches;

INSERT INTO Accounts
(AccountID,AccountType,Balance,CustomerID,BranchID)
VALUES
(106,'Current',70000,106,201),
(107,'Savings',55000,107,203),
(108,'Current',25000,108,202),
(109,'Savings',40000,109,203);

SELECT * FROM Accounts;

INSERT INTO Transactions
(TransactionID,TransactionDate,Amount,TransactionType,AccountID)
VALUES
(1006,'2025-09-21',12000,'Deposit',106),
(1007,'2025-03-4',35000,'Withdrawal',107),
(1008,'2026-02-22',32000,'Deposit',108),
(1009,'2025-09-2',3000,'Withdrawal',109);

SELECT * FROM Transactions;

-- INSERT INTO Loans
-- (LoanID,LoanAmount,InterestRate,StartDate,EndDate,CustomerID)
-- VALUES
-- (),
-- (),
-- (1008,'2026-02-22',3000,'Net Banking',108),
-- (1009,'2025-09-2',4000,'UPI',109);

SELECT * FROM Loans;

-- CASE STATEMENT :
SELECT * FROM Accounts;

SELECT CustomerID,Balance,
CASE
	WHEN Balance >= 50000 THEN "High Value"
    ELSE "Low Value"
END AS Category
FROM Accounts;

-- Categorize the deposits in the transactions table as per conditions given :
-- if above 10000(included) High amount
-- if 5000(included) to 10000 Medium amount
-- if upto 500 Low Amount
-- For transaction type Withdrawal "Not Applicable"

SELECT * 
FROM Transactions;

SELECT TransactionID, Amount,
CASE
	WHEN Amount >= 1000 THEN "High amount"
    WHEN Amount BETWEEN 500 AND 1000 THEN "Medium amount"
    WHEN Amount >= 500 THEN "Low amount"
    ELSE "Not Applicable"
END AS Category
FROM Transactions;

SELECT *
FROM transactions;

-- Functions
-- upper function 
SELECT UPPER(FirstName),UPPER(LastName)
FROM customers;

-- lower function
SELECT LOWER(FirstName),LOWER(LastName)
FROM customers;

-- Length Function and char-length
-- it is counting the bytes because one english character is equals to 1 byte:
SELECT LastName, LENGTH(LastName) FROM Customers;

-- ex:2 
SELECT length("Nagpur") AS characters;  -- gives o/p in no. of bytes
SELECT length("नागपुर");     -- gives o/p in no. of bytes
SELECT length("ナーグプル");   -- gives o/p in no. of bytes

SELECT length("Nagpur");   -- gives o/p in no. of characters
SELECT char_length("ナーグプル");   -- gives o/p in no. of characters

-- concat
SELECT customerID,CONCAT(FirstName," ",LastName) AS FullName,phone FROM Customers;

-- substring 
SELECT SUBSTRING('Quadratically',6);

SELECT CustomerID, concat(substring(FirstName,1,1),".",LastName) AS FullName,phone
FROM Customers;

-- Trim Function :
SELECT LENGTH("  Hello World  ");   -- without trim
SELECT LENGTH(TRIM("  Hello World  "));  -- with trim
SELECT LENGTH(TRIM(SUBSTRING("Hello World",6)));

-- Replace Function :
SELECT replace("MAT mat","M","C");   -- case sensitive hai

 -- Built in Functions
-- 1. Round
SELECT * FROM Accounts;

SELECT ROUND(AVG(Balance),2)
FROM Accounts
WHERE AccountType = 'Savings';

-- 2. CEIL OR CEILING : always gives output in higher side
SELECT CEIL(ROUND(AVG(Balance),2))
FROM Accounts
WHERE AccountType = 'Savings';

-- 3. Floor : returns value smaller
SELECT FLOOR(ROUND(AVG(Balance),2))
FROM Accounts
WHERE AccountType = 'Current';

SELECT *
FROM Transactions;

-- UPI AND AVG Amount from Transactions 
SELECT ROUND(AVG(Amount),2)
FROM Transactions
WHERE TransactionType = 'UPI';

-- USE Floor 
SELECT FLOOR(ROUND(AVG(Amount),2))
FROM Transactions
WHERE TransactionType = 'UPI';


-- MOD Values  -->gives us remainder after division
SELECT (7/3);
SELECT MOD(7,3);

-- POWER()
SELECT POWER(2,3); 
SELECT POWER(1.5,3);

-- SQRT()
SELECT sqrt(16);

-- DATE Functions AND TIME 
-- NOW Functions

SELECT NOW();  
SELECT current_date();
SELECT current_time();

-- YEAR,MONTH,DAY
SELECT * FROM customers;
SELECT YEAR(DateOfBirth),MONTH(DateOfBirth) ,DAY(DateOfBirth) 
FROM customers;

-- datediff : to find difference between the two dates
SELECT *
FROM Customers;

-- Display FullName, and age in years from customers
SELECT CONCAT(FirstName," ",LastName) AS FullName,DateOfBirth,floor(datediff(current_date(),dateofbirth)/365) as age
FROM customers;

-- date_add() -- expiry date
SELECT CONCAT(FirstName," ",LastName) AS FullName,
AccountCreationDate,
DATE_ADD(AccountCreationDate,INTERVAL 1 YEAR) AS KYCRenewal
FROM Customers;

-- Aggregate Functions 
-- 1.Count Function
SELECT *
FROM Customers;

SELECT COUNT(*) AS TotalCustomers 
FROM Customers;

SELECT COUNT(phone) AS TotalCustomers 
FROM Customers;

-- 2. Sum Function
SELECT * 
FROM Accounts;

SELECT SUM(Balance) AS TotalBalance
FROM Accounts;

SELECT SUM(Balance) AS SavingsBalance
FROM Accounts
WHERE AccountType = 'Savings';

-- AVG() Function
SELECT * 
FROM Accounts;

SELECT AVG(Balance) AS AvgAmountTransactions
FROM Accounts;
 
SELECT AVG(Balance) AS AvgAmountDeposited
FROM Accounts
WHERE AccountType = 'Savings';

-- MAX() AND MIN()
SELECT * 
FROM Accounts;

SELECT MAX(BALANCE)
FROM Accounts
WHERE AccountType = 'Savings';

SELECT MIN(BALANCE)
FROM Accounts
WHERE AccountType = 'Savings';

-- GROUP BY CLAUSE
SELECT * FROM Transactions;

SELECT TransactionType,ROUND(SUM(Amount)) AS TotalAmount
FROM Transactions
GROUP BY(TransactionType);

SELECT * FROM Accounts;

-- Print the group according to AccountType on SUM of balance and avg balance and also specify the count 
-- single group by condition 
SELECT AccountType,COUNT(*),
SUM(Balance) AS TotalBalance,
AVG(Balance) AS AvgBalance
FROM Accounts
GROUP BY(AccountType);

SELECT * FROM BRANCHES;

-- Multiple Group By conditions h branch
SELECT * FROM Accounts;
-- Number of Accounts on each branch
SELECT branchID,AccountType,COUNT(AccountType) AS NoOfAccounts
FROM Accounts
GROUP BY branchID,accountType
ORDER BY BranchID;

-- Having  group by ke results ko filter kar rahe hai
SELECT branchID,AccountType,COUNT(AccountType) AS NoOfAccounts
FROM Accounts
GROUP BY branchID,accountType
HAVING NoOfAccounts >= 2 AND AccountType = 'Savings';



SELECT * FROM customers;

-- Find No. of accounts creation in specific years
SELECT YEAR(AccountCreationDate) AS Years,
COUNT(YEAR(AccountCreationDate)) AS NoOfAccCreation
FROM Customers
GROUP BY YEAR(AccountCreationDate)
ORDER BY Years;

-- Joins 

SELECT * FROM Loans;
SELECT * FROM Customers;

-- Find all customers having loans with their names

SELECT c.customerID,c.FirstName,c.LastName,l.LoanAmount,l.InterestRate
FROM Customers c
INNER JOIN loans l
ON
c.CustomerID = l.CustomerID;

-- Find BranchNames for all the Accountids and AccountType is Savings
-- include accountid,accountype and branchname,branchaddress

SELECT * FROM Branches;
SELECT * FROM Accounts;

SELECT a.AccountId,a.AccountType,b.BranchName,b.BranchAddress
FROM Accounts a
INNER JOIN Branches b
ON
a.BranchId = b.BranchId
WHERE AccountType = 'Savings';

SELECT * FROM Transactions;
SELECT * FROM Accounts;

-- Find all the customers name,phone,accounttype,balance where account type is savings
 
SELECT c.FirstName,c.LastName,c.Phone,a.AccountType,a.Balance
FROM Customers c
INNER JOIN Accounts a
ON
c.CustomerId = a.CustomerId
WHERE AccountType = 'Savings';

-- Left Join :
SELECT * FROM Customers;

INSERT INTO Customers(CustomerId,FirstName,LastName,Email,Phone,AccountCreationDate,DateOfBirth)
VALUES
	(110,'Vikram','Joshi','vikram@gmail.com',9765439765,'2026-05-12','2003-03-03'),
    (111,'Ronit','Parmar','ronit@gmail.com',NULL,'2026-04-10','2001-07-01'),
    (112,'Ayush','Bhel','ayush@gmail.com',8786757657,'2024-01-23','2002-08-29');
    
-- Find the customers name and its acountType and Balance : 
SELECT c.FirstName,c.LastName,c.Phone,a.accountType,a.balance
FROM Customers c
LEFT JOIN Accounts a
ON c.CustomerId = a.CustomerId;

SELECT c.FirstName,c.LastName,c.Phone,a.accountType,a.balance
FROM Accounts a
LEFT JOIN Customers c
ON c.CustomerId = a.CustomerId;

SELECT c.FirstName,c.LastName,c.Phone,a.accountType,a.balance
FROM Customers c
JOIN Accounts a
ON c.CustomerId = a.CustomerId;

-- Right Join : second table will be the preference 
SELECT *
FROM Branches;

INSERT INTO Branches
VALUES
(204,'Nashik Branch','College Road,Nashik','464645');

SELECT *
FROM Accounts
ORDER BY AccountId;

SELECT *
FROM Customers
ORDER BY CustomerId;

INSERT INTO Accounts(AccountID,AccountType,Balance,CustomerId,BranchId)
VALUES
(206,'Savings',56000,111,204),
(207,'Current',92000,112,202);

SELECT *
FROM Accounts;

SELECT *
FROM Transactions;

SELECT * FROM Accounts;

INSERT INTO Transactions(TransactionId,TransactionDate,Amount,TransactionType,AccountId)
VALUES
(1010,'2025-03-10',8000,'Deposit',106),
(1011,'2025-03-15',1500,'Withdrawal',107),
(1012,'2025-03-20',12000,'Deposit',108),
(1013,'2025-04-05',4000,'Withdrawal',109),
(1014,'2025-04-10',7000,'Deposit',201),
(1015,'2025-04-15',2500,'Withdrawal',202),
(1016,'2025-05-01',6000,'Deposit',203),
(1017,'2025-05-10',2000,'Deposit',204);

INSERT INTO Transactions(TransactionId,TransactionDate,Amount,TransactionType,AccountId)
VALUES 
(1018,'2025-04-19',3000,'Withdrawal',205);

SELECT * FROM Transactions;
SELECT * FROM Accounts;
INSERT INTO Accounts(AccountId,AccountType,Balance,CustomerId,BranchID)
VALUES
(208,'Savings',12000,106,201),
(209,'Current',50000,107,202);

SELECT a.AccountId,CONCAT(c.FirstName," ",c.LastName) AS FullName,a.AccountType,a.Balance
FROM Customers c
INNER JOIN Accounts a 
ON
c.customerId = a.customerId
ORDER BY AccountID;

SELECT c.CustomerId,CONCAT(c.FirstName," ",c.LastName) AS FullName,a.AccountType,a.Balance
FROM Customers c
INNER JOIN Accounts a 
ON
c.customerId = a.customerId
ORDER BY CustomerId;

-- Full Outer Join (UNION)  not that much use
-- Joining Customers and accounts
USE BankingDB;
SELECT * FROM Customers c 
LEFT JOIN Accounts a 
ON c.CustomerId = a.AccountId 
UNION
SELECT * FROM Accounts a 
Right JOIN Customers c 
ON c.CustomerId = a.AccountId; 

-- Cross Join  not that important
SELECT * 
FROM Customers c 
CROSS JOIN Accounts a; 

-- Self Join


CREATE TABLE Employees(
	  EmployeeID INT PRIMARY KEY,
      EmployeeName VARCHAR(50) NOT NULL,
      ManagerID INT,
      Department VARCHAR(50),
	  Salary DECIMAL(10,2),
      JoiningDate DATE,
      BranchID INT,
     
     FOREIGN KEY (ManagerID)
     REFERENCES Employees(EmployeeID),
    
     FOREIGN KEY (BranchID)
     REFERENCES Branches(BranchID)
 ); 
 

ALTER TABLE Branches 
MODIFY BranchId INT;


ALTER TABLE Accounts
MODIFY BranchID INT;

ALTER TABLE Accounts
DROP FOREIGN KEY FK_BranchID;

SHOW CREATE TABLE Accounts;

ALTER TABLE Branches
MODIFY BranchID INT;

ALTER TABLE Accounts
MODIFY BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_BranchID
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

INSERT INTO Employees
    (EmployeeID, EmployeeName, ManagerID, Department, Salary, JoiningDate, BranchID)
VALUES
    (1, 'Rajesh Sharma', NULL, 'Management', 120000.00, '2018-04-15', 201),
    (2, 'Priya Patel', 1, 'Human Resources', 75000.00, '2019-06-10', 202),
    (3, 'Amit Kumar', 1, 'Finance', 82000.00, '2020-01-20', 203),
    (4, 'Sneha Verma', 1, 'IT', 95000.00, '2019-09-05', 204),
    (5, 'Rahul Singh', 1, 'Sales', 78000.00, '2021-03-12', 205),
    (6, 'Neha Joshi', 2, 'Human Resources', 55000.00, '2021-07-19', 201),
    (7, 'Vikas Gupta', 2, 'Human Resources', 52000.00, '2022-02-14', 202),
    (8, 'Pooja Mehta', 3, 'Finance', 60000.00, '2021-11-08', 203),
    (9, 'Suresh Yadav', 3, 'Finance', 58000.00, '2022-05-16', 204),
    (10, 'Anjali Deshmukh', 4, 'IT', 72000.00, '2020-08-24', 205),
    (11, 'Rohan Kulkarni', 4, 'IT', 68000.00, '2021-10-11', 201),
    (12, 'Kavita Rao', 4, 'IT', 65000.00, '2022-01-17', 202),
    (13, 'Arjun Malhotra', 5, 'Sales', 57000.00, '2022-06-20', 203),
    (14, 'Meena Shah', 5, 'Sales', 59000.00, '2021-12-06', 204),
    (15, 'Deepak Thakur', 5, 'Sales', 54000.00, '2023-01-09', 205),
    (16, 'Nitin Pawar', 6, 'Human Resources', 42000.00, '2023-04-18', 201),
    (17, 'Swati Mishra', 7, 'Human Resources', 40000.00, '2023-07-03', 202),
    (18, 'Manish Jain', 8, 'Finance', 45000.00, '2023-02-27', 203),
    (19, 'Komal Sinha', 9, 'Finance', 43000.00, '2023-08-14', 204),
    (20, 'Akash Bansal', 10, 'IT', 50000.00, '2023-05-22', 205);
    
SELECT * FROM Branches;
INSERT INTO Branches VALUES (
	205,'Amravati Branch','College Road',565457
);
SELECT * FROM Employees;

SELECT e.EmployeeID,e.EmployeeName AS Employee,m.EmployeeName AS Manager
FROM Employees e
LEFT JOIN Employees m 
ON e.ManagerID = m.EmployeeID;

-- Include Branch Name Also
SELECT e.EmployeeID,e.EmployeeName AS Employee,m.EmployeeName AS Manager,b.BranchName
FROM Employees e
LEFT JOIN Employees m 
ON e.ManagerID = m.EmployeeID
INNER JOIN Branches b 
ON
e.branchId = b.branchId;

SELECT * FROM Employees;

-- Employees Name for Sneha Verma 
SELECT * FROM Employees;
SELECT e.EmployeeId,e.EmployeeName,e.department,m.EmployeeName AS ManagerName
FROM Employees e 
INNER JOIN Employees m 
ON 
e.ManagerID = m.EmployeeID
WHERE m.employeename = 'Sneha Verma';

--  find customer names whoes avg balance is greater than savings account
SELECT * FROM Accounts;

SELECT CONCAT(c.FirstName," ",c.LastName) AS FullName,a.AccountType,AVG(a.Balance) AS AverageBalance
FROM Customers c 
LEFT JOIN Accounts a 
ON 
c.CustomerId = a.CustomerId 
WHERE a.AccountType = 'Savings'
GROUP BY FullName
HAVING AVG(a.Balance) > 51692.30;    -- hard coded daaldi isiliye hum subqueries use karte hai

SELECT AVG(Balance) FROM Accounts;

-- select,update,insert,delete we can use subquery 
-- important topic asked in interview  
-- subquery is query inside another query 
-- 1.Scaler SUb Query / Single Value Sub Query --> returns excatly one row and one column
-- 2.Mulltiple Row Sub Query 
-- 3.Table Sub Query 
-- 4. Correlated Sub Query

--  find customer names whoes avg balance is greater than savings account using subquery
SELECT * FROM Accounts;

SELECT CONCAT(c.firstName," ",c.lastName) AS FULLNAME,a.AccountType,a.Balance
FROM Customers c
LEFT JOIN Accounts a 
ON
c.CustomerId = a.CustomerId
WHERE AccountType = 'Savings' AND a.Balance > (
	SELECT AVG(Balance) FROM Accounts
);

-- Accountids having av balnace > savings account

SELECT AccountId,AccountType,Balance
FROM Accounts
WHERE AccountType = 'Savings' AND Balance > (
	SELECT AVG(Balance)
    FROM Accounts
);

-- Find the accounts having highest balance :
SELECT AccountId,CustomerId,Balance
FROM Accounts
WHERE Balance = (
	SELECT MAX(Balance) FROM Accounts
);

-- Find customers whose year of birth is earlier than the average year of birth of all customers 
SELECT *
FROM Customers; 

SELECT FirstName,AVG(YEAR(DateOfBirth))
FROM Customers
GROUP BY FirstName
HAVING AVG(YEAR(DateOfBirth)) < 2006;

-- Using sub query 
SELECT FirstName,LastName,DateOfBirth,YEAR(DateOfBirth) AS YearOfBirth
FROM Customers
WHERE Year(DateOfBirth) < (
	SELECT FLOOR(AVG(YEAR(DateOfBirth)))
    FROM Customers
);

SELECT AVG(YEAR(DateOfBirth)) FROM Customers;

-- Multi Row Sub Query :
-- returns more than one row,usually a single colummn 

-- Q.1 Find all customers who have taken at least one loan.  
SELECT *
FROM Customers;
SELECT * 
FROM Loans;

SELECT c.CustomerID,c.FirstName,c.LastName,l.LoanID,l.LoanAmount
FROM Loans l
LEFT JOIN Customers c
On
c.CustomerID = l.CustomerID
WHERE l.CustomerID IN (
	SELECT DISTINCT CustomerID FROM Loans
);

SELECT CustomerID,FirstName,Phone
FROM Customers
WHERE CustomerID IN (
	SELECT CustomerID FROM Loans
);

-- Q.2 Find all customers who have not taken any loan.
SELECT CustomerID,FirstName,Phone
FROM Customers
WHERE CustomerID NOT IN (
	SELECT CustomerID FROM Loans
);

-- Q.3 Find all customers who have at least one Savings account.
SELECT *
FROM Customers
WHERE CustomerID IN (
	SELECT CustomerID
    FROM Accounts 
    WHERE AccountType = 'Savings'
); 

SELECT CustomerID,AccountType
    FROM Accounts 
    WHERE AccountType = 'Savings';
    
-- Q.4 Find all customers who have an account in BranchID = 201.
SELECT *
FROM Customers
WHERE CustomerID IN (
	SELECT CustomerID
    FROM Accounts
    WHERE BranchID = 201
);  

SELECT *
    FROM Accounts
    WHERE BranchID = 201;
    
-- Q.5 Find all accounts whose balance is greater than any account in BranchID = 1.
SELECT *
FROM Accounts
WHERE Balance > ALL (
	SELECT balance FROM Accounts
	WHERE BranchID = 201
);

SELECT balance FROM Accounts
WHERE BranchID = 201 AND Balance > (
	SELECT Balance FROM Accounts
);

-- Q.6 Find the branch with highest average account balance
SELECT *
FROM Accounts;

SELECT AVG(Balance)
FROM Accounts;

-- Correlated SubQuery :  important hai
-- References one or more columns from the outer query.

-- SELECT u.username
-- from users u
-- WHERE u.FOLLOWERS > (
-- SELECT AVG(Followers)
-- FROM users
-- WHERE country = u.country
-- );

-- Q.7 Find accounts whose balance is greater than the average
-- balance of their respective branch
SELECT * FROM Accounts;

SELECT a.AccountID,a.Balance,a.BranchID 
FROM Accounts a
WHERE Balance > (
	SELECT AVG(a2.Balance)
    FROM Accounts a2
    WHERE a2.branchID = a.BranchID
    -- WHERE a2.BranchID IN(201,202,203,204)
);
SELECT AVG(Balance) FROM Accounts
WHERE BranchID = 201;
SELECT AVG(Balance) FROM Accounts
WHERE BranchID = 202;
SELECT AVG(Balance) FROM Accounts
WHERE BranchID = 203;
SELECT AVG(Balance) FROM Accounts
WHERE BranchID = 204;

-- Q.8	Find employees whose salary is greater than 
-- the average salary of their respective department.  
SELECT * FROM Employees;

SELECT e.EmployeeID,e.EmployeeName,e.Department,e.salary
FROM Employees e
WHERE Salary > (
	SELECT AVG(e2.Salary)
    FROM Employees e2 
    WHERE e2.Department = e.Department
);

-- Q.9 Find Customers who have more than one Account.
SELECT *
FROM Accounts a
WHERE a.CustomerID = (
	SELECT a2.CustomerID 
    FROM Accounts a2
    WHERE a2.CustomerID = a.CustomerID
);

SELECT COUNT(a2.CustomerID)
    FROM Accounts a2;
    
SELECT CustomerID,FirstName,LastName
FROM Customers c
WHERE (
	SELECT COUNT(*)
    FROM Accounts a 
    WHERE c.CustomerID = a.CustomerID
) > 1; 

SELECT CustomerID,COUNT(CustomerID) AS NumOFAcc
FROM Accounts
GROUP BY CustomerID
HAVING NumOFAcc > 1;

-- Table Sub Query Derived Table -- Inline View
-- Q.1 Find the average account balance fot each account type using a derived table
SELECT * FROM Accounts;

SELECT Accounts_Data.AccountType,Accounts_Data.Avg_Bal
FROM (
	SELECT AccountType,AVG(Balance)AS Avg_Bal
    FROM Accounts
	GROUP BY AccountType
) AS Accounts_Data;   -- correct kia 

SELECT AccountBalance.AccountType,AccountBalance.AvgBalance
FROM(
    SELECT AccountType,AVG(Balance) AS AvgBalance FROM Accounts
    GROUP BY (AccountType)
    ) AccountBalance;  -- sir ne kia tha
    
-- Q.2 Display only those account types whose average balance is greater than 50000.

SELECT AccountBalance.AccountType,AccountBalance.AvgBalance
FROM (
	SELECT AccountType,AVG(Balance) AS AvgBalance FROM Accounts
    GROUP BY (AccountType)
    ) AccountBalance
    WHERE AccountBalance.AvgBalance > 50000;
    
-- Q.3 Find top 3 Customers based on the total account balance :
SELECT AccountBalance.CustomerID,AccountBalance.FirstName,AccountBalance.TotalBalance
FROM(
	SELECT a.CustomerID,c.FirstName,SUM(a.Balance) AS TotalBalance
    FROM Accounts a
    INNER JOIN Customers c 
    ON
    a.customerID = c.CustomerID
    GROUP BY (CustomerID)
    ORDER BY TotalBalance DESC
    LIMIT 3
    ) AccountBalance;
    
-- SubQuery inside select clause :
-- Q.1 Display each customer along with the number of accounts they have:
SELECT c.CustomerID,
	(
    SELECT COUNT(*)
    FROM Accounts a2
    WHERE a2.customerID = c.customerID
    ) AS NumOfAcc
FROM Customers c
ORDER BY c.CustomerID;

-- Subqueries inside update clause,
-- increase the balance of accounts belonging to customers who have taken a loan by 5% 

UPDATE Accounts
SET Balance = balance + balance*0.05
WHERE customerID IN (
	SELECT customerID
    FROM Loans
);
SELECT * FROM Accounts;

-- Delete all the transactions below 1000 where transactiontype is withdrawal:

SELECT * FROM Transactions;

DELETE FROM Transactions
WHERE AccountID IN (
	SELECT AccountID FROM (
		SELECT Amount
		FROM Transactions 
		WHERE Amount < 15000 AND TransactionType = "Withdrawal")
AS temporary) AND TransactionType = "Withdrawal";

SELECT Amount
    FROM Transactions 
    WHERE Amount < 15000 AND TransactionType = "Withdrawal";

SELECT * FROM Accounts;

-- 34.Create a HighValueAccounts table and insert all accounts whose balance is greater than the average account balance.  
CREATE TABLE HighValAccounts (
	AccountID INT,
    CustomerID INT,
    BranchID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2),
    FOREIGN KEY (CustomerID) 
    REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID)
    REFERENCES Branches(BranchID)
);

SELECT * FROM HighValAccounts;

INSERT INTO HighValAccounts(AccountID,CustomerID,BranchID,AccountType,Balance) 
SELECT AccountID,CustomerID,BranchID,AccountType,Balance FROM Accounts
WHERE Balance > (
	SELECT AVG(Balance)
    FROM Accounts
);

-- 36.	Create a HighBalanceCustomers table and insert customers whose total account balance is greater than ₹50,000. 
SELECT * FROM Accounts;

CREATE TABLE HighBalanceCustomers(
	CustomerID INT,
    TotalBalance DECIMAL(10,2)
);
DROP TABLE HighBalanceCustomers;

INSERT INTO HighBalanceCustomers(CustomerID,TotalBalance)
SELECT CustomerID,TotalBalance 
FROM (SELECT CustomerID,SUM(Balance) AS TotalBalance
	FROM Accounts
	GROUP BY CustomerID) AS CustomerBalance
WHERE TotalBalance > 50000;

SELECT * FROM HighBalanceCustomers;

-- SQL Views :
-- virtual table create hota hai 
CREATE VIEW PremiumAccounts AS 
SELECT AccountID,AccountType,Balance,CustomerId
FROM Accounts
WHERE Balance > 50000;

SELECT * FROM PremiumAccounts
WHERE AccountType = 'Savings';

-- To show transaction details :
SELECT * FROM transactions;
SELECT * FROM Accounts;
SELECT * FROM PremiumAccounts;

CREATE OR REPLACE VIEW PremiumAccounts AS
SELECT a.AccountID,t.transactionID,a.AccountType,a.Balance,a.CustomerID
FROM Accounts a
INNER JOIN Transactions t 
ON 
a.AccountID = t.AccountID
WHERE a.Balance > 50000;

SELECT * FROM PremiumAccounts;

CREATE OR REPLACE VIEW PremiumAccounts AS
SELECT a.AccountID,t.TransactionID,a.AccountType,a.Balance,a.CustomerID
FROM Accounts a 
INNER JOIN Transactions t 
ON 
a.AccountID = t.AccountID
WHERE a.Balance > 50000
ORDER BY a.Balance DESC
LIMIT 2;

SELECT * FROM PremiumAccounts;
SELECT DISTINCT Balance,accountID FROM Accounts;

-- names bhi display karna with joins for the above question

-- Windows Function :
-- 1. Sum() Over()
SELECT * FROM Accounts;

SELECT AVG(Balance) 
FROM Accounts;

SELECT AccountId,AccountType,balance,
AVG(Balance) OVER() AS TotalAvgBal
FROM Accounts;

-- 2. Partition By 
SELECT AccountID,AccountType,balance,
AVG(Balance) OVER(PARTITION BY AccountType) AS TotalAvgBalance 
FROM Accounts;

-- 3. Order By 
SELECT AccountID,AccountType,balance,
AVG(balance) OVER(PARTITION BY AccountType ORDER BY Balance DESC) AS TotalAvgBalance
FROM Accounts; 

-- 4. Row Number:
SELECT AccountID,AccountType,Balance,
ROW_NUMBER() OVER() AS RowNo,
AVG(Balance) OVER() AS TotalAvgbalance
FROM Accounts;

-- 5. Rank:  this will skip repeated things 
SELECT AccountID,AccountType,Balance,
RANK() OVER(Order By Balance DESC) Ranks
FROM Accounts; 

-- 6. Dense Rank it will not skip 
SELECT AccountID,AccountType,Balance,
dense_rank() OVER(ORDER BY Balance DESC) RankS
FROM Accounts; 

SELECT abs(-450);

-- Revision
SELECT * FROM Accounts;

SELECT AccountType,SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;


-- Display all accounts with a row number based on account balance in descending order.

SELECT AccountID,CustomerID,Balance,AccountType,
ROW_NUMBER() OVER(ORDER BY Balance DESC) AS Ranks
FROM Accounts;

SELECT AccountID,CustomerID,AccountType,SUM(Balance)
OVER(PARTITION BY AccountType) AS TotalBalance
FROM Accounts;

-- AccountType ke basis pr ranking hai 
SELECT AccountID,CustomerID,Balance,AccountType,
ROW_NUMBER() OVER(PARTITION BY AccountType ORDER BY Balance DESC) AS Ranks
FROM Accounts;

-- Rank
SELECT AccountID,CustomerID,Balance,AccountType,
Rank() OVER(PARTITION BY AccountType ORDER BY Balance DESC) AS Ranks
FROM Accounts;

SELECT AccountID
FROM Accounts
ORDER BY AccountID DESC;

SELECT * FROM Accounts;

-- INSERT INTO Accounts(AccountID,AccountType,Balance,CustomerID,BranchID)
-- VALUES(210,"Current",70000,);

-- Q.1 Display all accounts along with average account balance.

SELECT *,AVG(Balance) OVER(PARTITION BY AccountType) AS AvgBalance
FROM Accounts; 

-- Q.2 Display highest balance accounts in each branch.

SELECT * FROM Branches;
SELECT * FROM Accounts; 

SELECT *,RANK() OVER(PARTITION BY BranchID ORDER BY Balance)
FROM Accounts;


SELECT AccountsData.MaxBal,AccountsData.BranchID,
RANK() OVER(PARTITION BY BranchID ORDER BY MaxBal DESC) AS Ranking
FROM (
	SELECT MAX(Balance) AS MaxBal,BranchID
    FROM Accounts
    GROUP BY BranchID
) AS AccountsData;

SELECT * FROM
(SELECT AccountID,Balance,BranchID,
RANK() OVER(PARTITION BY BranchID ORDER BY Balance DESC) AS Ranking
FROM Accounts) AS RankingTable
WHERE Ranking = 1; -- thode modifications karne hai

SELECT * FROM Employees;

-- Q.3 Display each employee along with the average salary of their department. 

SELECT EmployeeName,Department,Salary,AVG(Salary)
OVER(PARTITION BY Department) AS DeptSalary
FROM Employees;

-- Display the employees whose salary is greater then their departments avg salary.alter

SELECT * FROM Employees;

SELECT EmployeeName,Department,Salary,AVG(Salary)
OVER(PARTITION BY Department) AS DeptSalary
FROM Employees
WHERE (
	SELECT Salary,AVG(Salary)
    FROM Employees
    WHERE Salary > AVG(Salary)
);

SELECT * FROM Employees;

SELECT * FROM(
SELECT EmployeeName,Department,Salary,AVG(Salary)
OVER(PARTITION BY Department) AS DeptSalary
FROM Employees) AS EmpTable
WHERE Salary > DeptSalary;

-- Divide all the employees into 4 salary-based groups

 SELECT Salary 
 FROM Employees
 ORDER BY Salary DESC;
 

SELECT EmployeeID,EmployeeName,Salary,
NTILE(3) OVER(ORDER BY Salary DESC) AS DeptSalary
FROM Employees;