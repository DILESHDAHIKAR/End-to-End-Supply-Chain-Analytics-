-- Q1. Table row counts
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'shipments', COUNT(*) FROM shipments
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL SELECT 'inventory', COUNT(*) FROM inventory
UNION ALL SELECT 'purchase_orders', COUNT(*) FROM purchase_orders;

-- Q2. Revenue by product category
SELECT p.category, SUM(oi.line_revenue_inr) AS total_revenue_inr,
       SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue_inr DESC;

-- Q3. Carrier delivery performance (delivered shipments only)
SELECT carrier, COUNT(*) AS delivered_shipments,
       ROUND(AVG(lead_time_days)::NUMERIC, 2) AS avg_lead_time_days,
       ROUND(AVG(delay_days)::NUMERIC, 2) AS avg_delay_days,
       ROUND(100.0 * SUM(CASE WHEN delay_days > 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS late_rate_pct
FROM clean_shipments
WHERE shipment_status = 'Delivered'
GROUP BY carrier
ORDER BY late_rate_pct DESC;

-- Q4. Regional delivery performance
SELECT o.order_region, COUNT(*) AS delivered_orders,
       ROUND(AVG(s.lead_time_days)::NUMERIC, 2) AS avg_lead_time_days,
       ROUND(AVG(s.delay_days)::NUMERIC, 2) AS avg_delay_days,
       SUM(CASE WHEN s.delay_days > 0 THEN 1 ELSE 0 END) AS late_orders
FROM clean_orders o
JOIN clean_shipments s ON o.order_id = s.order_id
WHERE s.shipment_status = 'Delivered'
GROUP BY o.order_region
ORDER BY avg_delay_days DESC;

-- Q5. CTE: order value and fulfillment details at order grain
WITH order_values AS (
  SELECT order_id, SUM(line_revenue_inr) AS order_value_inr,
         SUM(quantity) AS total_units
  FROM order_items GROUP BY order_id
)
SELECT o.order_id, o.order_region, o.order_priority,
       ov.order_value_inr, ov.total_units,
       s.shipment_status, s.lead_time_days, s.delay_days
FROM clean_orders o
LEFT JOIN order_values ov ON o.order_id = ov.order_id
LEFT JOIN clean_shipments s ON o.order_id = s.order_id
ORDER BY ov.order_value_inr DESC
LIMIT 100;

-- Q6. Window function: rank carriers by average delay


WITH carrier_delay AS (
    SELECT
        carrier,
        AVG(delay_days) AS avg_delay_days
    FROM clean_shipments
    WHERE shipment_status = 'Delivered'
    GROUP BY carrier
)

SELECT
    carrier,
    ROUND(avg_delay_days::NUMERIC, 2) AS avg_delay_days,
    RANK() OVER (
        ORDER BY avg_delay_days DESC
    ) AS delay_rank
FROM carrier_delay
ORDER BY delay_rank;


-- Q7. Inventory stockout rate by category
SELECT p.category, COUNT(*) AS inventory_records,
       SUM(i.stockout_flag) AS stockout_records,
       ROUND(100.0 * SUM(i.stockout_flag) / COUNT(*), 2) AS stockout_rate_pct
FROM inventory i
JOIN products p ON i.product_id = p.product_id
GROUP BY p.category
ORDER BY stockout_rate_pct DESC;

-- Q8. Inventory below reorder level by warehouse
SELECT w.warehouse_name, COUNT(*) AS sku_warehouse_records,
       SUM(i.below_reorder_flag) AS below_reorder_records,
       SUM(i.stockout_flag) AS stockout_records
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name
ORDER BY stockout_records DESC;

-- Q9. Supplier actual vs promised procurement lead time

SELECT
    su.supplier_name,
    COUNT(*) AS received_pos,

    ROUND(AVG(po.actual_supply_lead_days)::NUMERIC, 2)
        AS avg_actual_days,

    ROUND(AVG(po.promised_supply_lead_days)::NUMERIC, 2)
        AS avg_promised_days,

    ROUND(
        AVG(
            po.actual_supply_lead_days - po.promised_supply_lead_days
        )::NUMERIC, 2
    ) AS avg_variance_days

FROM purchase_orders po

JOIN suppliers su
    ON po.supplier_id = su.supplier_id

WHERE po.po_status = 'Received'

GROUP BY su.supplier_id, su.supplier_name

ORDER BY avg_variance_days DESC;


-- Q10. Monthly revenue trend

-- Query: Monthly Sales Revenue and Order Trend Analysis

SELECT
    TO_CHAR(TO_DATE(o.order_date, 'YYYY-MM-DD'), 'YYYY-MM')
        AS order_month,

    ROUND(SUM(oi.line_revenue_inr)::NUMERIC, 2)
        AS monthly_revenue_inr,

    COUNT(DISTINCT o.order_id)
        AS total_orders

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

GROUP BY
    TO_CHAR(TO_DATE(o.order_date, 'YYYY-MM-DD'), 'YYYY-MM')

ORDER BY order_month;


-- Q11. Order priority and delivery performance

SELECT
    o.order_priority,

    COUNT(*) AS delivered_orders,

    ROUND(AVG(s.lead_time_days)::NUMERIC, 2)
        AS avg_lead_time_days,

    ROUND(
        (
            100.0 * SUM(
                CASE
                    WHEN s.delay_days > 0 THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(*), 0)
        )::NUMERIC, 2
    ) AS late_rate_pct

FROM clean_orders o

JOIN clean_shipments s
    ON o.order_id = s.order_id

WHERE s.shipment_status = 'Delivered'

GROUP BY o.order_priority

ORDER BY late_rate_pct DESC;


-- Q12. Null checks for selected important fields

SELECT
  SUM(CASE WHEN order_channel IS NULL OR TRIM(order_channel) = '' THEN 1 ELSE 0 END) AS missing_order_channel
FROM orders;

SELECT
  SUM(CASE WHEN actual_delivery_date IS NULL THEN 1 ELSE 0 END) AS missing_actual_delivery_date,
  SUM(CASE WHEN lead_time_days IS NULL THEN 1 ELSE 0 END) AS missing_lead_time,
  SUM(CASE WHEN delay_days IS NULL THEN 1 ELSE 0 END) AS missing_delay_days,
  SUM(CASE WHEN shipping_cost_inr IS NULL THEN 1 ELSE 0 END) AS missing_shipping_cost
FROM shipments;




SELECT COUNT(*) FILTER (WHERE order_channel IS NULL OR BTRIM(order_channel) = '') AS missing_order_channel
FROM orders;

SELECT
  COUNT(*) FILTER (WHERE actual_delivery_date IS NULL) AS missing_actual_delivery_date,
  COUNT(*) FILTER (WHERE lead_time_days IS NULL) AS missing_lead_time,
  COUNT(*) FILTER (WHERE delay_days IS NULL) AS missing_delay_days,
  COUNT(*) FILTER (WHERE shipping_cost_inr IS NULL) AS missing_shipping_cost
FROM shipments;