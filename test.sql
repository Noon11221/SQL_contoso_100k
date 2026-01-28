CREATE VIEW cohort_analysis AS    
    WITH customer_revenue AS (   
        SELECT
            s.customerkey,
            s.orderdate,
            SUM(quantity*netprice*exchangerate) AS total_revenue,
            COUNT(s.orderkey) AS total_orders,
            c.countryfull,
            c.age,
            c.givenname,
            c.surname
        FROM sales s
        LEFT JOIN customer c ON s.customerkey = c.customerkey
        GROUP BY 
            s.customerkey, 
            s.orderdate, 
            c.customerkey, 
            c.countryfull,
            c.age,
            c.givenname,
            c.surname
        ORDER BY s.customerkey, s.orderdate
    )
    SELECT
        cr.*,
        MIN(orderdate) OVER (PARTITION BY customerkey ORDER BY orderdate) AS first_order_date,
        EXTRACT(YEAR FROM MIN(cr.orderdate) OVER (PARTITION BY cr.customerkey ORDER BY cr.orderdate)) AS cohort_year
    FROM customer_revenue cr
