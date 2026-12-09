/*
	- Stored Procedures: Monthly Gross Sales Report
	- Stored procedure is a way to automate repeated tasks such as creating same report for different customers.
    - One can provide multiple values as input to run a query and get the aggregated report.
    - Use function called FIND_IN_SET
    - To call single customer use "CALL get_monthly_gross_sales_for_customer('90002002');"
    - To call multiple customers use "CALL get_monthly_gross_sales_for_customer('90002002,90002005,90002008');"
*/

-- Generate monthly gross sales report for any customer using stored procedure

DELIMITER $$

CREATE PROCEDURE get_monthly_gross_sales_for_customer(
    in_customer_codes TEXT
)
BEGIN
    SELECT
        fs.date,
        SUM(ROUND(fs.sold_quantity * fg.gross_price, 2)) AS monthly_sales
    FROM fact_sales_monthly AS fs
    JOIN fact_gross_price AS fg
        ON fg.fiscal_year = get_fiscal_year(fs.date)
        AND fg.product_code = fs.product_code
    WHERE FIND_IN_SET(fs.customer_code, in_customer_codes) > 0
    GROUP BY fs.date
    ORDER BY fs.date;
END $$

DELIMITER ;