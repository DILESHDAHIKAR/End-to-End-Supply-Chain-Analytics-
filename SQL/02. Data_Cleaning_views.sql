-- Query 1: Data Cleaning and Standardization of Order Information

DROP VIEW IF EXISTS clean_orders;
CREATE VIEW clean_orders AS
SELECT
  order_id,
  date(order_date) AS order_date,
  customer_id,
  warehouse_id,
  NULLIF(TRIM(order_region), '') AS order_region,
  COALESCE(NULLIF(TRIM(order_priority), ''), 'Unknown') AS order_priority,
  COALESCE(NULLIF(TRIM(order_channel), ''), 'Unknown') AS order_channel,
  COALESCE(NULLIF(TRIM(payment_method), ''), 'Unknown') AS payment_method
FROM orders;

-- Display cleaned order records
SELECT *
FROM clean_orders
LIMIT 100;

-- Query 2: Data Cleaning and Standardization of Shipment Information

DROP VIEW IF EXISTS clean_shipments;
CREATE VIEW clean_shipments AS
SELECT
  shipment_id,
  order_id,
  COALESCE(NULLIF(TRIM(carrier), ''), 'Unknown') AS carrier,
  date(ship_date) AS ship_date,
  date(promised_delivery_date) AS promised_delivery_date,
  date(actual_delivery_date) AS actual_delivery_date,
  COALESCE(NULLIF(TRIM(shipment_status), ''), 'Unknown') AS shipment_status,
  CAST(lead_time_days AS REAL) AS lead_time_days,
  CAST(delay_days AS REAL) AS delay_days,
  CAST(shipping_cost_inr AS REAL) AS shipping_cost_inr
FROM shipments;

-- Display cleaned shipment records
SELECT *
FROM clean_shipments
LIMIT 100;

-- Query 3: Order-Level Aggregation and Sales Performance Summary
DROP VIEW IF EXISTS order_item_summary;
CREATE VIEW order_item_summary AS
SELECT
  order_id,
  COUNT(*) AS total_line_items,
  SUM(quantity) AS total_units,
  SUM(line_revenue_inr) AS order_value_inr,
  AVG(discount_pct) AS average_discount_pct
FROM order_items
GROUP BY order_id;

-- Display order-level sales summary
SELECT *
FROM order_item_summary
ORDER BY order_value_inr DESC
LIMIT 100;

-- Query 4: Integrated Supply Chain Analytical Dataset and Delivery Performance Analysis
DROP VIEW IF EXISTS supply_chain_analytical_base;
CREATE VIEW supply_chain_analytical_base AS
SELECT
  o.order_id,
  o.order_date,
  EXTRACT(YEAR FROM o.order_date)::INTEGER AS order_year,
  EXTRACT(MONTH FROM o.order_date)::INTEGER AS order_month,
  o.order_region,
  o.order_priority,
  o.order_channel,
  o.payment_method,
  o.customer_id,
  c.customer_type,
  c.customer_region,
  c.customer_city,
  o.warehouse_id,
  w.warehouse_name,
  w.region AS warehouse_region,
  COALESCE(oi.total_line_items, 0) AS total_line_items,
  COALESCE(oi.total_units, 0) AS total_units,
  oi.order_value_inr,
  oi.average_discount_pct,
  s.shipment_id,
  s.carrier,
  s.ship_date,
  s.promised_delivery_date,
  s.actual_delivery_date,
  s.shipment_status,
  s.lead_time_days,
  s.delay_days,
  s.shipping_cost_inr,
  CASE
    WHEN s.shipment_status = 'Delivered' AND s.delay_days > 0 THEN 1
    WHEN s.shipment_status = 'Delivered' AND s.delay_days <= 0 THEN 0
    ELSE NULL
  END AS late_delivery_flag,
  CASE
    WHEN s.shipment_status = 'Delivered' AND s.delay_days <= 0 THEN 1
    WHEN s.shipment_status = 'Delivered' AND s.delay_days > 0 THEN 0
    ELSE NULL
  END AS on_time_delivery_flag
FROM clean_orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN warehouses w ON o.warehouse_id = w.warehouse_id
LEFT JOIN order_item_summary oi ON o.order_id = oi.order_id
LEFT JOIN clean_shipments s ON o.order_id = s.order_id;

-- Display integrated supply chain analytical dataset
SELECT *
FROM supply_chain_analytical_base
LIMIT 100;


-- Query 5: Inventory Management and Stock Availability Analysis

DROP VIEW IF EXISTS inventory_analysis;
CREATE VIEW inventory_analysis AS
SELECT
  i.product_id,
  p.product_name,
  p.category,
  p.supplier_id,
  su.supplier_name,
  i.warehouse_id,
  w.warehouse_name,
  w.region AS warehouse_region,
  i.opening_stock_units,
  i.stock_received_units,
  i.demand_units,
  i.closing_stock_units,
  i.reorder_level_units,
  i.below_reorder_flag,
  i.stockout_flag
FROM inventory i
LEFT JOIN products p ON i.product_id = p.product_id
LEFT JOIN suppliers su ON p.supplier_id = su.supplier_id
LEFT JOIN warehouses w ON i.warehouse_id = w.warehouse_id;


-- Display inventory analysis records
SELECT *
FROM inventory_analysis
LIMIT 100;

-- Query 6: Supplier Performance and Procurement Efficiency Analysis
DROP VIEW IF EXISTS supplier_performance;
CREATE VIEW supplier_performance AS
SELECT
  po.supplier_id,
  su.supplier_name,
  su.supplier_region,
  su.supplier_type,
  COUNT(*) AS total_purchase_orders,
  SUM(CASE WHEN po.po_status = 'Received' THEN 1 ELSE 0 END) AS received_purchase_orders,
  SUM(po.ordered_quantity) AS total_ordered_quantity,
  SUM(po.received_quantity) AS total_received_quantity,
  AVG(CASE WHEN po.po_status = 'Received' THEN po.actual_supply_lead_days END) AS avg_actual_lead_days,
  AVG(CASE WHEN po.po_status = 'Received' THEN po.promised_supply_lead_days END) AS avg_promised_lead_days
FROM purchase_orders po
LEFT JOIN suppliers su ON po.supplier_id = su.supplier_id
GROUP BY po.supplier_id, su.supplier_name, su.supplier_region, su.supplier_type;


-- Display supplier performance records
SELECT *
FROM supplier_performance
ORDER BY total_purchase_orders DESC;