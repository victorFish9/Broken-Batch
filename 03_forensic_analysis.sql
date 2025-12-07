--1. CHECK FOR DUPCLICATE TRANSACTION IDS

SELECT
    transaction_id,
    COUNT(*) AS DUPLICATE_COUNT
FROM
    staging_sales_data
GROUP BY
    transaction_id
HAVING
    COUNT(*) > 1;

--2. CHECK FOR INVALID DATE FORMATS

SELECT
    staging_id,
    transaction_id,
    sale_date
FROM
    staging_sales_data
WHERE
    sale_date NOT SIMILAR TO '[0-9]{4}-[0-9]{2}-[0-9]{2}';


--3. CHECK FOR NULLS IN NOT NULL COLUMNS

SELECT
    staging_id,
    transaction_id,
    customer_id
    amount
FROM
    staging_sales_data
WHERE
    customer_id IS NULL
    OR amount IS NULL;

--4. CHECK FOR NON-NUMERIC AMOUNTS

SELECT
    staging_id,
    transaction_id,
    amount
FROM
    staging_sales_data
WHERE
    amount !~ '^[0-9]+(\.[0-9]+)?$';

