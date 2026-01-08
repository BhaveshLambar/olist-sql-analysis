SELECT 
	c.customer_state,
	ROUND(AVG(oi.price + oi.freight_value),2) AS avg_order_value
FROM order_items oi
JOIN orders o
	ON oi.order_id = o.order_id
JOIN customers c
	ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY avg_order_value DESC LIMIT 5;