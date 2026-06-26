ALTER TABLE customers ADD PRIMARY KEY (customer_id);
ALTER TABLE product ADD PRIMARY KEY (product_id);
ALTER TABLE sellers ADD PRIMARY KEY (seller_id);
ALTER TABLE orders ADD PRIMARY KEY (order_id);

-- Link Orders to Customers
ALTER TABLE orders 
ADD CONSTRAINT fk_orders_customers 
FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

-- Link Order Items to Orders
ALTER TABLE order_items 
ADD CONSTRAINT fk_items_orders 
FOREIGN KEY (order_id) REFERENCES orders(order_id);

-- Link Order Items to Products
ALTER TABLE order_items 
ADD CONSTRAINT fk_items_products 
FOREIGN KEY (product_id) REFERENCES product(product_id);

-- Link Order Items to Sellers
ALTER TABLE order_items 
ADD CONSTRAINT fk_items_sellers 
FOREIGN KEY (seller_id) REFERENCES sellers(seller_id);

SELECT 
    p.product_category_name,
    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue,
    COUNT(oi.order_id) AS total_units_sold
FROM order_items oi
JOIN product p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;