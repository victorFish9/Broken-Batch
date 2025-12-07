CREATE TABLE staging_sales_data (
   staging_id SERIAL PRIMARY KEY,
   transaction_id VARCHAR(50) ,
   customer_id VARCHAR(50) ,
   product_id VARCHAR(50) ,
   sale_date VARCHAR(50) ,
   amount VARCHAR(50),
   region VARCHAR(50)
);

CREATE TABLE sales_data (
    sale_id SERIAL PRIMARY KEY,
    transaction_id UUID NOT NULL UNIQUE, 
    customer_id INT NOT NULL,            
    product_id VARCHAR(20) NOT NULL,
    sale_date DATE NOT NULL,             
    amount DECIMAL(10, 2) NOT NULL CHECK (amount >= 0),
    region VARCHAR(50)
);

INSERT INTO staging_sales_data (transaction_id, customer_id, product_id, sale_date, amount, region) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', '101', 'WIDGET-A', '2023-10-01', '50.00', 'North'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', '102', 'WIDGET-B', '2023-10-01', '25.50', 'South'),
('c2eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', '103', 'WIDGET-A', '2023-10-02', '50.00', 'East'),
('d3eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', '104', 'WIDGET-C', '2023-10-03', '100.00', 'West'),
('e4eebc99-9c0b-4ef8-bb6d-6bb9bd380a15', '105', 'WIDGET-B', '2023-10-03', '25.50', 'North');



-- ERROR TYPE 1: Duplicate Transaction ID (Violation of UNIQUE constraint)
-- This ID matches the first row above
INSERT INTO staging_sales_data (transaction_id, customer_id, product_id, sale_date, amount, region) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', '106', 'WIDGET-X', '2023-10-04', '75.00', 'South');

-- ERROR TYPE 2: Invalid Date Format (Violation of DATE type)
INSERT INTO staging_sales_data (transaction_id, customer_id, product_id, sale_date, amount, region) VALUES
('f5eebc99-9c0b-4ef8-bb6d-6bb9bd380a16', '107', 'WIDGET-A', '2023/13/01', '50.00', 'East'); -- Month 13 doesn't exist

-- ERROR TYPE 3: NULL in a NOT NULL column (Missing Customer ID)
INSERT INTO staging_sales_data (transaction_id, customer_id, product_id, sale_date, amount, region) VALUES
('g6eebc99-9c0b-4ef8-bb6d-6bb9bd380a17', NULL, 'WIDGET-B', '2023-10-05', '25.50', 'West');

-- ERROR TYPE 4: Non-Numeric Amount (Violation of DECIMAL type)
INSERT INTO staging_sales_data (transaction_id, customer_id, product_id, sale_date, amount, region) VALUES
('h7eebc99-9c0b-4ef8-bb6d-6bb9bd380a18', '108', 'WIDGET-C', '2023-10-05', 'Free', 'North');

-- ERROR TYPE 5: Orphaned Data / Dirty Strings
INSERT INTO staging_sales_data (transaction_id, customer_id, product_id, sale_date, amount, region) VALUES
('i8eebc99-9c0b-4ef8-bb6d-6bb9bd380a19', '109', '  WIDGET-A  ', '2023-10-06', '50.00', 'South'); -- Trailing whitespace