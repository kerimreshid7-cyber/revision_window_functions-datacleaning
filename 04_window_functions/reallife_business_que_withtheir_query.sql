/*Challenge 6 — Rank Orders by Revenue*/
SELECT order_id,
       amount * quantity-coalesce(discount,0) AS revenue,
       RANK() OVER (ORDER BY amount * quantity-coalesce(discount,0) DESC) AS revenue_rank
FROM orders_manual;


/*Challenge 7 — Row Number per Customer*/
SELECT customer_name,
       order_date,
       ROW_NUMBER() OVER (
           PARTITION BY customer_name
           ORDER BY order_date
       ) AS order_sequence
FROM orders_manual;


/*Challenge 8 — Running Total Revenue*/
SELECT order_date,
       amount * quantity AS revenue,
       SUM(amount * quantity) OVER (
           ORDER BY order_date
       ) AS running_total
FROM orders_manual;


/*Challenge 9 — Average Revenue per Category */
SELECT category,
       amount * quantity AS revenue,
       AVG(amount * quantity) OVER (
           PARTITION BY category
       ) AS avg_category_revenue
FROM orders_manual;


/*Challenge 10 — Compare Order to Category Maximum
Performance comparison.*/
SELECT order_id,
       category,
       amount * quantity AS revenue,
       MAX(amount * quantity) OVER (
           PARTITION BY category
       ) AS max_category_revenue
FROM orders_manual;


/*Challenge 11 — Count Orders per Payment Method*/
SELECT payment_method,
       COUNT(*) OVER (
           PARTITION BY payment_method
       ) AS method_count
FROM orders_manual;


/*Challenge 12 — Dense Rank Customers by Spending*/
SELECT customer_name,
       SUM(amount * quantity) AS total_spent,
       DENSE_RANK() OVER (
           ORDER BY SUM(amount * quantity) DESC
       ) AS rank_position
FROM orders_manual
GROUP BY customer_name;


/*Challenge 13 — Top 3 Orders per Month*/
SELECT *
FROM (
    SELECT order_id,
           date_trunc('month', order_date) AS month,
           amount * quantity AS revenue,
           ROW_NUMBER() OVER (
               PARTITION BY date_trunc('month', order_date)
               ORDER BY amount * quantity DESC
           ) AS rn
    FROM orders_manual
) t
WHERE rn <= 3;


/*Challenge 14 — Revenue Buckets Using NTILE
Divide orders into 4 revenue groups.
Business:
Customer segmentation.*/
SELECT order_id,
       amount * quantity AS revenue,
       NTILE(4) OVER (ORDER BY amount * quantity DESC) AS quartile
FROM orders_manual;


/*Challenge 15 — Moving Average Revenue (3 Orders)*/
SELECT order_date,
       amount * quantity AS revenue,
       AVG(amount * quantity) OVER (
           ORDER BY order_date
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS moving_avg
FROM orders_manual;