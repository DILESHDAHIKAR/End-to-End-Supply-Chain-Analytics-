CREATE TABLE IF NOT EXISTS customers (
  customer_id TEXT PRIMARY KEY,
  customer_type TEXT,
  customer_region TEXT,
  customer_city TEXT,
  customer_since_year INTEGER
);

SELECT * FROM customers;

CREATE TABLE IF NOT EXISTS warehouses (
  warehouse_id TEXT PRIMARY KEY,
  warehouse_name TEXT,
  region TEXT,
  city TEXT,
  storage_capacity_units INTEGER
);

SELECT * FROM warehouses;


CREATE TABLE IF NOT EXISTS suppliers (
  supplier_id TEXT PRIMARY KEY,
  supplier_name TEXT,
  supplier_region TEXT,
  supplier_rating REAL,
  standard_supply_lead_days INTEGER,
  supplier_type TEXT
);

SELECT * FROM suppliers;


CREATE TABLE IF NOT EXISTS products (
  product_id TEXT PRIMARY KEY,
  product_name TEXT,
  category TEXT,
  unit_cost_inr REAL,
  unit_price_inr REAL,
  supplier_id TEXT,
  reorder_level_units INTEGER,
  product_weight_kg REAL,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

SELECT * FROM products;


CREATE TABLE IF NOT EXISTS orders (
  order_id TEXT PRIMARY KEY,
  order_date TEXT,
  customer_id TEXT,
  warehouse_id TEXT,
  order_region TEXT,
  order_priority TEXT,
  order_channel TEXT,
  payment_method TEXT,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);

SELECT * FROM orders;


CREATE TABLE IF NOT EXISTS order_items (
  order_item_id TEXT PRIMARY KEY,
  order_id TEXT,
  product_id TEXT,
  quantity INTEGER,
  unit_selling_price_inr REAL,
  discount_pct REAL,
  line_revenue_inr REAL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE IF NOT EXISTS shipments (
  shipment_id TEXT PRIMARY KEY,
  order_id TEXT UNIQUE,
  carrier TEXT,
  ship_date TEXT,
  promised_delivery_date TEXT,
  actual_delivery_date TEXT,
  shipment_status TEXT,
  lead_time_days REAL,
  delay_days REAL,
  shipping_cost_inr REAL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE IF NOT EXISTS inventory (
  product_id TEXT,
  warehouse_id TEXT,
  opening_stock_units INTEGER,
  stock_received_units INTEGER,
  demand_units INTEGER,
  closing_stock_units INTEGER,
  reorder_level_units INTEGER,
  below_reorder_flag INTEGER,
  stockout_flag INTEGER,
  PRIMARY KEY (product_id, warehouse_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);

CREATE TABLE IF NOT EXISTS purchase_orders (
  po_id TEXT PRIMARY KEY,
  po_date TEXT,
  supplier_id TEXT,
  product_id TEXT,
  warehouse_id TEXT,
  ordered_quantity INTEGER,
  received_quantity INTEGER,
  promised_supply_lead_days REAL,
  actual_supply_lead_days REAL,
  po_status TEXT,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);