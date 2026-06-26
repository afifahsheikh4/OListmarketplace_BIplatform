-- for sellers : late in delivering order

SELECT 
    c.customer_state,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(EXTRACT(DAY FROM (
        NULLIF(o.order_delivered_customer_date::text, '')::timestamp - 
        NULLIF(o.order_purchase_timestamp::text, '')::timestamp
    )))::numeric, 1) AS avg_delivery_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
  AND o.order_delivered_customer_date::text != '{}'
  AND o.order_delivered_customer_date::text != ''
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;


-- customers who did most orders find the amount they spend and after how many days did they return back
SELECT 
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    ROUND(SUM(p.payment_value)::numeric, 2) AS total_amount_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_unique_id
ORDER BY total_amount_spent DESC
LIMIT 10;




-- Revenue by Customer State
SELECT 
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value)::numeric, 2) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;

-- Top Sellers by Revenue
SELECT 
    s.seller_id,
    s.seller_state,
    ROUND(SUM(oi.price)::numeric, 2) AS total_sales_revenue
FROM sellers s
JOIN order_items oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_state
ORDER BY total_sales_revenue DESC
LIMIT 10;

-- for app: average late deliveries of sellers along with how many orders they have received 
SELECT 
    c.customer_state,
    COUNT(o.order_id) AS total_late_deliveries,
    ROUND(AVG(EXTRACT(DAY FROM (
        NULLIF(o.order_delivered_customer_date::text, '')::timestamp - 
        NULLIF(o.order_estimated_delivery_date::text, '')::timestamp
    )))::numeric, 1) AS avg_days_overdue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND o.order_delivered_customer_date::text != '{}'
  AND o.order_estimated_delivery_date::text != '{}'
  AND o.order_delivered_customer_date::text != ''
  AND o.order_estimated_delivery_date::text != ''
  -- Only count it if the actual delivery date happened AFTER the estimated promise date
  AND NULLIF(o.order_delivered_customer_date::text, '')::timestamp > NULLIF(o.order_estimated_delivery_date::text, '')::timestamp
GROUP BY c.customer_state
ORDER BY total_late_deliveries DESC;