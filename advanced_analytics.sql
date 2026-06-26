WITH customer_rfm AS (
    SELECT 
        c.customer_unique_id,
        -- Recency: Subtract the customer's last order date from a fixed platform max date
        EXTRACT(DAY FROM ('2018-09-01'::timestamp - MAX(NULLIF(o.order_purchase_timestamp::text, '')::timestamp))) AS recency_days,
        -- Frequency: Total orders placed
        COUNT(DISTINCT o.order_id) AS frequency,
        -- Monetary: Total amount spent
        ROUND(SUM(p.payment_value)::numeric, 2) AS monetary_value
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN payments p ON o.order_id = p.order_id
    WHERE o.order_purchase_timestamp IS NOT NULL 
      AND o.order_purchase_timestamp::text != ''
    GROUP BY c.customer_unique_id
)
SELECT * FROM customer_rfm
ORDER BY frequency DESC, monetary_value DESC
LIMIT 10;
