SELECT 
	c.customer_state,
	ROUND(SUM(oi.price + oi.freight_value),2) AS total_revenue
FROM order_items oi
JOIN orders o
	ON oi.order_id = o.order_id
JOIN customers c
	ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;
	
