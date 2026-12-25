PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS customers (
 customer_id INTEGER PRIMARY KEY, full_name TEXT NOT NULL,
 email TEXT NOT NULL UNIQUE, phone TEXT
);
CREATE TABLE IF NOT EXISTS products (
 product_id INTEGER PRIMARY KEY, product_name TEXT NOT NULL,
 unit_price NUMERIC NOT NULL CHECK(unit_price >= 0),
 stock_qty INTEGER NOT NULL DEFAULT 0 CHECK(stock_qty >= 0)
);
CREATE TABLE IF NOT EXISTS orders (
 order_id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL,
 order_date TEXT NOT NULL,
 status TEXT NOT NULL CHECK(status IN ('PENDING','CONFIRMED','SHIPPED','DELIVERED','CANCELLED')),
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE IF NOT EXISTS order_items (
 order_item_id INTEGER PRIMARY KEY, order_id INTEGER NOT NULL,
 product_id INTEGER NOT NULL, quantity INTEGER NOT NULL CHECK(quantity > 0),
 unit_price NUMERIC NOT NULL CHECK(unit_price >= 0),
 UNIQUE(order_id, product_id),
 FOREIGN KEY(order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
 FOREIGN KEY(product_id) REFERENCES products(product_id)
);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_items_order ON order_items(order_id);
