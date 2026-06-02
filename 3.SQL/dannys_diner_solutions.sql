-- 1. What is the total amount each customer spent at the restaurant? 

SELECT customer_id,SUM(price) FROM sales s 
JOIN menu m ON s.product_id = m.product_id
GROUP BY customer_id;

-- 2. How many days has each customer visited the restaurant?
SELECT customer_id,COUNT(DISTINCT order_date) AS days_visited FROM sales GROUP BY customer_id;

-- 3. What was the first item from the menu purchased by each customer?

SELECT customer_id,product_name FROM 
(SELECT s.customer_id,order_date,product_name,
RANK() OVER(PARTITION BY customer_id ORDER BY order_date) AS cust 
FROM sales s
JOIN menu m ON s.product_id = m.product_id) AS x
WHERE x.cust = 1;

-- with CTEs
with x as (
SELECT s.customer_id,order_date,product_name,
RANK() OVER(PARTITION BY customer_id ORDER BY order_date) AS cust 
FROM sales s
JOIN menu m ON s.product_id = m.product_id
)
SELECT customer_id,product_name FROM x WHERE x.cust=1;


-- 4. What was the second item from the menu purchased by each customer?

SELECT customer_id,product_name FROM 
(SELECT s.customer_id,order_date,product_name,
DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY order_date) AS cust 
FROM sales s
JOIN menu m ON s.product_id = m.product_id) AS x
WHERE x.cust = 2;

-- What is the most purchased item on the menu?
SELECT product_name,COUNT(m.product_id) AS number_of_purchases FROM sales s
JOIN menu m ON s.product_id = m.product_id
GROUP BY product_name
ORDER BY number_of_purchases DESC LIMIT 1;

-- 5. What is the most purchased item on the menu and how many times was it purchased by all customers?
SELECT customer_id,m.product_name,COUNT(m.product_id) AS number_of_purchases FROM sales s
JOIN menu m ON s.product_id = m.product_id
WHERE product_name = 
(
SELECT product_name FROM sales s
JOIN menu m ON s.product_id = m.product_id
GROUP BY m.product_name
ORDER BY COUNT(m.product_id) DESC LIMIT 1
)
GROUP BY product_name,customer_id;



-- 6. Which item was the most popular for each customer?
-- create a view 

CREATE VIEW view1 AS 
SELECT customer_id,COUNT(m.product_id) AS number_of_purchases,product_name, 
RANK() OVER(PARTITION BY customer_id ORDER BY COUNT(m.product_id) DESC) AS RNK1 
FROM sales s 
JOIN menu m ON s.product_id = m.product_id
GROUP BY customer_id,product_name;

-- DROP VIEW view1;

-- Which item was the most popular for each customer? using CTEs
WITH x AS 
(
SELECT customer_id,COUNT(m.product_id) AS number_of_purchases,product_name, 
RANK() OVER(PARTITION BY customer_id ORDER BY COUNT(m.product_id) DESC) AS RNK1 
FROM sales s 
JOIN menu m ON s.product_id = m.product_id
GROUP BY customer_id,product_name
)
SELECT customer_id,product_name FROM x WHERE x.RNK1 = 1;

-- using CTE but with a view 
WITH x AS 
(
SELECT * FROM view1
)
SELECT customer_id,product_name FROM x WHERE x.RNK1 = 1;


-- 7.	Which item was purchased first by the customer after they became a member?
with x AS
(
SELECT s.customer_id,order_date,join_date,product_name,price,
DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY order_date) AS purchase_sequence 
FROM sales s
JOIN members mb ON s.customer_id = mb.customer_id 
JOIN menu m ON s.product_id = m.product_id
WHERE order_date >= join_date
)
SELECT customer_id,product_name FROM x WHERE x.purchase_sequence = 1;


-- 8.	Which item was purchased just before the customer became a member?
with x AS
(
SELECT s.customer_id,order_date,join_date,product_name,price,
DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY order_date DESC) AS purchase_sequence 
FROM sales s
JOIN members mb ON s.customer_id = mb.customer_id 
JOIN menu m ON s.product_id = m.product_id
WHERE order_date <= join_date
)
SELECT customer_id,product_name FROM x WHERE x.purchase_sequence = 1;

-- 9.	What is the total items and amount spent for each member before they became a member?
SELECT s.customer_id,COUNT(m.product_id) AS total_items,SUM(price) AS amount_spent
FROM sales s
JOIN members mb ON s.customer_id = mb.customer_id 
JOIN menu m ON s.product_id = m.product_id
WHERE order_date <= join_date
GROUP BY customer_id;


-- 10.	If each $1 spent equates to 10 points and sushi has a 2x points multiplier - 
-- how many points would each customer have?
SELECT s.customer_id,
SUM(CASE 
WHEN product_name = 'sushi' THEN price*20 
ELSE price*10 END) AS total_points
FROM sales s 
JOIN menu m ON s.product_id = m.product_id
GROUP BY customer_id;


INSERT INTO sales (customer_id,order_date,product_id) VALUES(NULL,'2021-01-13',2),('B','2021-01-15',3);
-- NULL values 
SELECT * FROM sales WHERE customer_id IS NOT NULL; #display all the non null rows 

SELECT COALESCE(customer_id,"No customer ID") AS cust1 FROM sales;

# Mathematical & statistical functions
SELECT ABS(-15);
SELECT ROUND(15.1321,2);
SELECT CEIL(10.52);
SELECT FLOOR(10.52);
SELECT POWER(2,4);
SELECT SQRT(100);
SELECT MOD(10,3);

# aggregation functions - SUM(),COUNT(),AVG(),MIN(),MAX()
SELECT STDDEV(price) FROM menu;
SELECT VARIANCE(price) FROM menu;

SELECT STDDEV_POP(price),STDDEV_SAMP(price) FROM menu;
SELECT VAR_POP(price),VAR_SAMP(price) FROM menu;