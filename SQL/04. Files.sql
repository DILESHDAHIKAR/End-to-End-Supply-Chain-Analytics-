

-- Export 1: Supply Chain Analytical Dataset

SELECT *
FROM supply_chain_analytical_base;


-- Export 2: Inventory Analysis Dataset

SELECT *
FROM inventory_analysis;


-- Export 3: Supplier Performance Dataset

SELECT *
FROM supplier_performance;



-- Export 4: Monthly Revenue Analysis

SELECT
    TO_CHAR(TO_DATE(o.order_date, 'YYYY-MM-DD'), 'YYYY-MM')
        AS order_month,

    ROUND(SUM(oi.line_revenue_inr)::NUMERIC, 2)
        AS monthly_revenue_inr,

    COUNT(DISTINCT o.order_id) AS total_orders

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

GROUP BY
    TO_CHAR(TO_DATE(o.order_date, 'YYYY-MM-DD'), 'YYYY-MM')

ORDER BY order_month;