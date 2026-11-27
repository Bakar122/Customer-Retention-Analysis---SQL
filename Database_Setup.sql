-- Run in a new PostgreSQL database (e.g. customer_retention).
-- Import Online_Retail.csv using pgAdmin's Import/Export Data dialog:
-- CSV, header Yes, encoding WIN1252 (or LATIN1 if required).
-- Columns must remain in the order shown below.
CREATE TABLE online_retail (
    invoice_no text,
    stock_code text,
    description text,
    quantity integer,
    invoice_date text,
    unit_price numeric,
    customer_id integer,
    country text
);

-- Run after importing the CSV:
SELECT COUNT(*) AS source_rows FROM online_retail;
