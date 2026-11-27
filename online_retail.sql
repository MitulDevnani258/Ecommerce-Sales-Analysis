CREATE DATABASE ecommerce_analysis;

USE ecommerce_analysis;

select * from ecommerce_analysis.online_retail_cleaned as online_retail;

select * from online_retail;
SET SQL_SAFE_UPDATES = 0;

UPDATE online_retail
SET InvoiceDate = STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i');

ALTER TABLE online_retail
MODIFY InvoiceDate DATETIME;

SET SQL_SAFE_UPDATES = 1;
select * from online_retail;
SELECT COUNT(*) AS total_records
FROM online_retail;
SELECT
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0
AND UnitPrice > 0;

SELECT
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0
AND UnitPrice > 0;