SELECT 
	COUNT(*) AS repeat_customers
FROM (
	SELECT
		c.customer_unique_id,
		COUNT(o.order_id) AS order_count
	FROM orders o
	JOIN customers c
		ON o.customer_id = c.customer_id
	GROUP BY c.customer_unique_id
	HAVING COUNT(o.order_id) > 1
) t;