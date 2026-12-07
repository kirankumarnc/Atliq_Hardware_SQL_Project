/*
Task 3: Yearly gross sales report for Croma India

Output columns:
	-- Fiscal Year
	-- Total Gross Sales Amount

Scope:
	-- Customer: Croma, India market (customer_code = 90002002)
	-- Period: All available fiscal years

Dependency:
	-- get_fiscal_year() function (AtliQ's fiscal year starts in September)
*/

SELECT
	fg.fiscal_year,
    ROUND(SUM(fg.gross_price * fs.sold_quantity), 2) AS yearly_gross_sales
FROM fact_sales_monthly AS fs
JOIN fact_gross_price AS fg
	ON fg.product_code = fs.product_code AND
    fg.fiscal_year = get_fiscal_year(fs.date)
WHERE fs.customer_code = 90002002
GROUP BY fg.fiscal_year
ORDER BY fg.fiscal_year ASC;