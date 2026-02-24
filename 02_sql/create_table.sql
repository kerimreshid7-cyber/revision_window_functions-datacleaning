
CREATE TABLE orders_manual (
    order_id INT PRIMARY KEY,
    customer_name TEXT,
    email TEXT,
    phone TEXT,
    payment_method TEXT,
    product_name TEXT,
    category TEXT,
    amount NUMERIC(10,2),
    quantity INT,
    discount NUMERIC(10,2),
    order_date TIMESTAMP,
    shipped_date TIMESTAMP
);
