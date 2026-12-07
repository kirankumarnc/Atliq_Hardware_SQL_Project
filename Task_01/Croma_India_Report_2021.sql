/*
Task 1: Monthly product-level sales report for Croma India (FY 2021)
Output columns: 
	-- Month
	-- Product Name
	-- Variant
	-- Sold Quantity
	-- Gross Price Per Item
	-- Gross Price Total

Scope:
	-- Customer: Croma, India market (customer_code = 90002002)
	-- Period: FY 2021 (Sep 2020 to Aug 2021)

Dependency:
	-- get_fiscal_year() function (AtliQ's fiscal year starts in September)
*/

-- -- Get the customer code for Croma (India market). Result: 90002002, used in the main query below. 
SELECT * FROM gdb0041.dim_customer
WHERE customer LIKE '%croma%' AND market = 'India';

-- Gross Sales Report: Monthly Product Transactions
-- Perform JOINs to pull product information and the gross price

SELECT
	f.date,
    f.product_code,
    p.product,
    p.variant,
    f.sold_quantity,
    g.gross_price,
    ROUND((g.gross_price * f.sold_quantity), 2) AS gross_price_total
FROM fact_sales_monthly AS f
JOIN dim_product AS p
	ON p.product_code = f.product_code
JOIN fact_gross_price AS g
	ON g.product_code = f.product_code 
	   AND 
	   g.fiscal_year = get_fiscal_year(f.date)
WHERE 
	customer_code = 90002002 AND 
    get_fiscal_year(date) = 2021
ORDER BY date ASC;

