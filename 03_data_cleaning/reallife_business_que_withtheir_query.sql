/*Challenge 1 — Clean Customer Names
Remove spaces and fix empty names.*/
SELECT order_id,
       TRIM(customer_name) AS clean_name
FROM orders_manual;


/*Challenge 2 — Replace Missing Discounts with 0*/
SELECT order_id,
       price * quantity - COALESCE(discount, 0) AS revenue
FROM orders_manual;


/*Challenge 3 — Identify Bad Emails
Find customers with empty or NULL email.*/
SELECT *
FROM orders_manual
WHERE NULLIF(TRIM(email), '') IS NULL;


/*Challenge 4 — Order Value Category*/
  SELECT order_id,
       price * quantity AS order_value,
       CASE
           WHEN price * quantity >= 1000 THEN 'High'
           WHEN price * quantity >= 500 THEN 'Medium'
           ELSE 'Low'
       END AS category
FROM orders_manual;



/*Challenge 5 — Delivery Status Classification*/
SELECT order_id,
       shipped_date - order_date AS delivery_time,
       CASE
           WHEN shipped_date IS NULL THEN 'Not Shipped'
           WHEN shipped_date - order_date > INTERVAL '3 days' THEN 'Late'
           ELSE 'On Time'
       END AS delivery_status
FROM orders_manual;
