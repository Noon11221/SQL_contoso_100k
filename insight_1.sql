-- HOW DOW CUSTOMER GROUPS GENERATE REVENUE OVER TIME?


SELECT
    cohort_year,
    ROUND(SUM(total_revenue)::numeric, 2) AS revenue,
    COUNT(DISTINCT customerkey) AS total_customers,
    ROUND(SUM(total_revenue)::numeric / NULLIF(COUNT(DISTINCT customerkey),0), 2) AS customer_revenue
FROM cohort_analysis
GROUP BY cohort_year
ORDER BY cohort_year;



SELECT * FROM cohort_analysis

SELECT
    cohort_year,
    ROUND(SUM(total_revenue)::numeric, 2) AS revenue,
    COUNT(DISTINCT customerkey) AS total_customers,
    ROUND(
        SUM(total_revenue)::numeric 
        / NULLIF(COUNT(DISTINCT customerkey), 0),
        2
    ) AS revenue_per_customer
FROM cohort_analysis
GROUP BY cohort_year
ORDER BY cohort_year;