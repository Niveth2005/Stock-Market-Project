--- step1: create database
create database Stock_Market_Database;
use Stock_Market_Database;

---- Step 2 : create tables

--- 1. Companies Table

CREATE TABLE companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100),
    sector VARCHAR(50),
    market_cap BIGINT,
    exchange_id INT
);
--- 2. Exchanges Table

CREATE TABLE exchanges (
    exchange_id INT PRIMARY KEY AUTO_INCREMENT,
    exchange_name VARCHAR(50),
    country VARCHAR(50)
);
--- 3.Stocks Table

CREATE TABLE stocks (
    stock_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT,
    stock_symbol VARCHAR(10) UNIQUE,
    listing_date DATE,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);
--- 4. Investors Tables

CREATE TABLE investors (
    investor_id INT PRIMARY KEY AUTO_INCREMENT,
    investor_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
);
--- 5. Brokers Table

CREATE TABLE brokers (
    broker_id INT PRIMARY KEY AUTO_INCREMENT,
    broker_name VARCHAR(50),
    commission_rate DECIMAL(5,2)
);
--- 6. Trading Accounts Table

CREATE TABLE trading_accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    investor_id INT,
    broker_id INT,
    balance DECIMAL(15,2),
    FOREIGN KEY (investor_id) REFERENCES investors(investor_id),
    FOREIGN KEY (broker_id) REFERENCES brokers(broker_id)
);
--- 7. Transactions Table

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    stock_id INT,
    transaction_type ENUM('BUY','SELL'),
    quantity INT,
    price DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES trading_accounts(account_id),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);
--- 8. Portfolio Table

CREATE TABLE portfolio (
    portfolio_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    stock_id INT,
    total_shares INT,
    FOREIGN KEY (account_id) REFERENCES trading_accounts(account_id),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);
--- 9.Price History Table

CREATE TABLE price_history (
    price_id INT PRIMARY KEY AUTO_INCREMENT,
    stock_id INT,
    price_date DATE,
    open_price DECIMAL(10,2),
    close_price DECIMAL(10,2),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);
--- 10.  Dividends Table

CREATE TABLE dividends (
    dividend_id INT PRIMARY KEY AUTO_INCREMENT,
    stock_id INT,
    dividend_amount DECIMAL(10,2),
    dividend_date DATE,
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);
--- 11. Watchlist Table

CREATE TABLE watchlist (
    watchlist_id INT PRIMARY KEY AUTO_INCREMENT,
    investor_id INT,
    stock_id INT,
    FOREIGN KEY (investor_id) REFERENCES investors(investor_id),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);
--- 12. Payments Table

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    amount DECIMAL(15,2),
    payment_type ENUM('DEPOSIT','WITHDRAW'),
    payment_date DATE,
    FOREIGN KEY (account_id) REFERENCES trading_accounts(account_id)
);
--- Exchanges
INSERT INTO exchanges VALUES
(1,'NSE','India'),
(2,'BSE','India');

--- Companies
INSERT INTO companies VALUES
(1,'TCS','IT',1200000000,1),
(2,'Infosys','IT',900000000,1),
(3,'Reliance','Energy',1500000000,2);

--- Investors
INSERT INTO investors VALUES
(1,'Nivi','nivi@gmail.com','Chennai'),
(2,'Arun','arun@gmail.com','Madurai'),
(3,'Priya','priya@gmail.com','Coimbatore');

--- Brokers
INSERT INTO brokers VALUES
(1,'Zerodha',0.03),
(2,'Upstox',0.02);

-- Stocks
INSERT INTO stocks VALUES
(1,1,'TCS','2004-08-25'),
(2,2,'INFY','1993-06-14'),
(3,3,'RELIANCE','1977-11-08');

---  Trading Accounts
INSERT INTO trading_accounts VALUES
(1,1,1,100000),
(2,2,2,150000),
(3,3,1,200000);

---  Payments
INSERT INTO payments VALUES
(1,1,50000,'DEPOSIT','2024-02-01'),
(2,2,70000,'DEPOSIT','2024-02-02'),
(3,3,20000,'WITHDRAW','2024-02-05');

--- Transactions
INSERT INTO transactions VALUES
(1,1,1,'BUY',10,3500,'2024-02-10'),
(2,2,2,'BUY',20,1400,'2024-02-12'),
(3,3,3,'SELL',5,2500,'2024-02-15');

--- Portfolio
INSERT INTO portfolio VALUES
(1,1,1,10),
(2,2,2,20),
(3,3,3,5);

--- Dividends
INSERT INTO dividends VALUES
(1,1,25,'2024-03-01'),
(2,2,20,'2024-03-05'),
(3,3,15,'2024-03-10');

-- Price History
INSERT INTO price_history VALUES
(1,1,'2024-02-10',3480,3500),
(2,2,'2024-02-12',1380,1400),
(3,3,'2024-02-15',2480,2500);

--- Watchlist
INSERT INTO watchlist VALUES
(1,1,2),
(2,2,1),
(3,3,3);

--- Step 4: SQL Query

--- 1. Display investors with their trading account balance

SELECT i.investor_name, t.account_id, t.balance
FROM investors i
JOIN trading_accounts t
ON i.investor_id = t.investor_id;

--- 2.Show company names with their stock symbols

SELECT c.company_name, s.stock_symbol
FROM companies c
JOIN stocks s
ON c.company_id = s.company_id;

--- 3. Display all stock exchanges available in the system

SELECT exchange_name
FROM exchanges;

--- 4.Show companies with their stock exchange

SELECT c.company_name, e.exchange_name
FROM companies c
JOIN exchanges e
ON c.exchange_id = e.exchange_id;

--- 5.Display stocks that give dividends

SELECT s.stock_symbol, d.dividend_amount
FROM dividends d
JOIN stocks s
ON d.stock_id = s.stock_id;


 --- 6.Find total deposit amount for each trading account
SELECT account_id, SUM(amount) AS total_deposit
FROM payments
WHERE payment_type = 'DEPOSIT'
GROUP BY account_id;

 --- 7.Find the total quantity of stocks traded

SELECT stock_id, SUM(quantity) AS total_traded
FROM transactions
GROUP BY stock_id;

--- 8.Find the total portfolio shares in each trading account

SELECT account_id, SUM(total_shares) AS total_shares
FROM portfolio
GROUP BY account_id;

--- 9. Display all stock symbols and their listing date

SELECT stock_symbol, listing_date
FROM stocks;

--- 10. Show all investors from Chennai
SELECT *
FROM investors
WHERE city = 'Chennai';

use Stok_Market_Database;
select * from Companies;
select * from Stocks;
select * from Investors;
select * from Brokers;
select * from Trading accounts;
select * from Transaction;
select * from Prortfolio;
select * from dividends;
select * from Price history;
select * from Watching;
select * from Exchanges;
select * from Payments;
