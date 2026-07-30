create database fraud_analysis;
use fraud_analysis;

select count(*) from creditcard;
select 1;
show variables like "local_infile";
set global local_infile=ON;
select version();
show global variables like "local_infile";
create table creditcard(
Time DOUBLE,
    V1 DOUBLE,
    V2 DOUBLE,
    V3 DOUBLE,
    V4 DOUBLE,
    V5 DOUBLE,
    V6 DOUBLE,
    V7 DOUBLE,
    V8 DOUBLE,
    V9 DOUBLE,
    V10 DOUBLE,
    V11 DOUBLE,
    V12 DOUBLE,
    V13 DOUBLE,
    V14 DOUBLE,
    V15 DOUBLE,
    V16 DOUBLE,
    V17 DOUBLE,
    V18 DOUBLE,
    V19 DOUBLE,
    V20 DOUBLE,
    V21 DOUBLE,
    V22 DOUBLE,
    V23 DOUBLE,
    V24 DOUBLE,
    V25 DOUBLE,
    V26 DOUBLE,
    V27 DOUBLE,
    V28 DOUBLE,
    Amount DOUBLE,
    Class TINYINT
);
select count(*) as total_rows from creditcard;
drop table creditcard;
show tables;
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cleaned_creditcard.csv'
INTO TABLE creditcard
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT * FROM creditcard LIMIT 10;
SELECT COUNT(*) AS Total_Transactions FROM creditcard;
select class,COUNT(*) AS Transactions FROM creditcard Group BY Class;
SELECT
ROUND(
SUM(Class) * 100 / COUNT(*),
4
) AS Fraud_Percentage
FROM creditcard;
SELECT
ROUND(
(COUNT(*) - SUM(Class)) * 100 / COUNT(*),
4
) AS Genuine_Percentage
FROM creditcard;
SELECT
ROUND(AVG(Amount),2) AS Average_Transaction
FROM creditcard;
SELECT
MAX(Amount) AS Highest_Transaction
FROM creditcard;
SELECT
MIN(Amount) AS Lowest_Transaction
FROM creditcard;
SELECT
Class,
ROUND(AVG(Amount),2) AS Average_Amount
FROM creditcard
GROUP BY Class;
SELECT
MAX(Amount) AS Highest_Fraud
FROM creditcard
WHERE Class=1;
SELECT
MIN(Amount) AS Lowest_Fraud
FROM creditcard
WHERE Class=1;
SELECT *
FROM creditcard
WHERE Class=1
ORDER BY Amount DESC
LIMIT 10;

SELECT COUNT(*) AS Total_Transactions
FROM creditcard;

SELECT Class,COUNT(*) AS Transactions FROM creditcard GROUP BY Class;

SELECT
ROUND((SUM(Class) * 100.0) / COUNT(*),4) AS Fraud_Percentage
FROM creditcard;

SELECT
ROUND(AVG(Amount),2) AS Average_Amount
FROM creditcard;

SELECT
MAX(Amount) AS Highest_Transaction
FROM creditcard;

SELECT
MIN(Amount) AS Lowest_Transaction
FROM creditcard;

SELECT
Class,
ROUND(AVG(Amount),2) AS Average_Amount
FROM creditcard
GROUP BY Class;

SELECT *
FROM creditcard
WHERE Class = 1
ORDER BY Amount DESC
LIMIT 10;

SELECT *
FROM creditcard
WHERE Class=0
ORDER BY Amount DESC
LIMIT 10;

SELECT
COUNT(*) AS Fraud_Count,
ROUND(AVG(Amount),2) AS Avg_Fraud,
MAX(Amount) AS Max_Fraud,
MIN(Amount) AS Min_Fraud
FROM creditcard
WHERE Class=1;

SELECT
COUNT(*) AS Genuine_Count,
ROUND(AVG(Amount),2) AS Avg_Genuine,
MAX(Amount) AS Max_Genuine,
MIN(Amount) AS Min_Genuine
FROM creditcard
WHERE Class=0;

show databases;
describe creditcard;