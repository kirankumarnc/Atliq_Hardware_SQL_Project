/*
	Task 2: Monthly gross sales report for Croma India
	Expected output:
		- Month
		- Total gross sales amount
        
	Scope:
	-- Customer: Croma, India market (customer_code = 90002002)
	-- Period: All available months

	Dependency:
	-- get_fiscal_year() function (AtliQ's fiscal year starts in September)
*/

SELECT
	fs.date AS month,
    ROUND(SUM(fg.gross_price * fs.sold_quantity), 2) AS gross_price_total
FROM fact_sales_monthly AS fs
JOIN fact_gross_price AS fg
	ON fg.product_code = fs.product_code AND
    fg.fiscal_year = get_fiscal_year(fs.date)
WHERE customer_code = 90002002
GROUP BY fs.date
ORDER BY fs.date ASC;