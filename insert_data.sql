PRAGMA foreign_keys = ON;
INSERT INTO customers VALUES
(1,'Arun Kumar','arun@example.com','9000000001'),
(2,'Meena Raj','meena@example.com','9000000002'),
(3,'Kavin S','kavin@example.com','9000000003');
INSERT INTO products VALUES
(101,'Wireless Mouse',499,40),(102,'USB Keyboard',799,25),
(103,'Laptop Stand',999,15),(104,'USB-C Cable',199,100);
INSERT INTO orders VALUES
(1001,1,'2026-12-20','CONFIRMED'),
(1002,2,'2026-12-21','SHIPPED'),
(1003,1,'2026-12-22','PENDING');
INSERT INTO order_items VALUES
(1,1001,101,2,499),(2,1001,104,1,199),
(3,1002,102,1,799),(4,1002,103,1,999),
(5,1003,104,3,199);
