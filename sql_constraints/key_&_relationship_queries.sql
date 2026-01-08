ALTER TABLE customers ADD PRIMARY KEY (customer_id);

ALTER TABLE orders ADD PRIMARY KEY (order_id);

ALTER TABLE orders 
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

ALTER TABLE order_items ADD PRIMARY KEY (order_id, order_item_id);

ALTER TABLE order_items
ADD CONSTRAINT fk_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);