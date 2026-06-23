-- ============================================================
-- Bike Store Sales Analysis - Business Questions (SQL Server)
-- ============================================================

-- Q1) Display a list of all sales orders with staff id is 9.
SELECT *
FROM sales.orders
WHERE staff_id = 9

-- Q2) Name all the customers who live in New York and provide a phone number.
SELECT first_name + ' ' + last_name AS 'full name'
FROM sales.customers
WHERE city = 'New York' AND phone IS NOT NULL

-- Q3) List all the customers names who ordered from store_id = 2.
SELECT c.first_name + ' ' + c.last_name AS 'customer name'
FROM sales.customers c INNER JOIN sales.orders o
ON c.customer_id = o.customer_id
WHERE o.store_id = 2

-- Q4) List all staff names with discount > 0.05
SELECT DISTINCT s.first_name + ' ' + s.last_name AS 'staff name'
FROM sales.staffs s INNER JOIN sales.orders o
ON s.staff_id = o.staff_id INNER JOIN sales.order_items i
ON o.order_id = i.order_id
WHERE i.discount > 0.05

-- Q5) Display the names of the customers who ordered from Baldwin Bikes and Santa Cruz Bikes stores.
SELECT DISTINCT c.first_name + ' ' + c.last_name AS 'customer name'
FROM sales.customers c INNER JOIN sales.orders o
ON c.customer_id = o.customer_id INNER JOIN sales.stores s
ON o.store_id = s.store_id
WHERE s.store_name IN ('Baldwin Bikes','Santa Cruz Bikes')

-- Q6) Display the item ID and name whose discount is more than 0.05.
SELECT i.item_id, p.product_name
FROM sales.order_items i INNER JOIN production.products p
ON i.product_id = p.product_id
WHERE i.discount > 0.05

-- Q7) How many total serving customers does BikeStore have?
SELECT COUNT(customer_id) AS 'total serving customers'
FROM sales.customers

-- Q8) How many total orders are there?
SELECT COUNT(order_id) AS 'total orders'
FROM sales.orders

-- Q9) Which store has the highest number of sales?
SELECT TOP 1 s.store_name, COUNT(o.order_id) AS 'no. sales'
FROM sales.orders o INNER JOIN sales.stores s
ON o.store_id = s.store_id
GROUP BY s.store_name
ORDER BY COUNT(o.order_id) DESC

-- Q10) Which store had the highest sales, and for which month?
SELECT TOP 1 s.store_name, YEAR(o.order_date) AS year, MONTH(o.order_date) AS month,
 SUM(i.list_price * i.quantity * (1 - i.discount)) AS 'sales amount'
FROM sales.order_items i INNER JOIN sales.orders o
ON i.order_id = o.order_id INNER JOIN sales.stores s
ON o.store_id = s.store_id
GROUP BY s.store_name, YEAR(o.order_date), MONTH(o.order_date)
ORDER BY SUM(i.list_price * i.quantity * (1 - i.discount)) DESC

-- Q11) How many orders has each customer placed (top 10 customers)?
SELECT TOP 10 c.customer_id, c.first_name + ' ' + c.last_name AS 'customer name',
 COUNT(o.order_id) AS 'total orders'
FROM sales.customers c INNER JOIN sales.orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY COUNT(o.order_id) DESC

-- Q12) Which are the TOP 3 selling products (best sellers)?
SELECT TOP 3 p.product_name, COUNT(DISTINCT order_id) AS 'no. orders'
FROM sales.order_items i INNER JOIN production.products p
ON p.product_id = i.product_id
GROUP BY p.product_name
ORDER BY COUNT(DISTINCT order_id) DESC

-- Q13) What was the first and last order placed by the customer who has placed the maximum number of orders?
SELECT customer_id, MIN(order_date) AS 'first date', MAX(order_date) AS 'last date'
FROM sales.orders
WHERE customer_id IN (
    SELECT customer_id
    FROM sales.orders
    GROUP BY customer_id
    HAVING COUNT(order_id) = (
        SELECT MAX([no. orders])
        FROM (
            SELECT COUNT(order_id) AS 'no. orders'
            FROM sales.orders
            GROUP BY customer_id
        ) x
    )
)
GROUP BY customer_id

-- Q14) For every customer, what is the cheapest product and the most costly product they have bought?
SELECT o.customer_id, p.product_name, x.price, 'most cost' AS flag
FROM production.products p INNER JOIN (
    SELECT o.customer_id, MAX(i.list_price) AS 'price'
    FROM sales.orders o INNER JOIN sales.order_items i
    ON o.order_id = i.order_id
    GROUP BY o.customer_id
) x ON x.price = p.list_price
INNER JOIN sales.orders o ON x.customer_id = o.customer_id
INNER JOIN sales.order_items i ON o.order_id = i.order_id
INNER JOIN production.products pp ON p.product_id = i.product_id
WHERE pp.product_id = p.product_id
UNION
SELECT o.customer_id, p.product_name, x.price, 'cheapest cost' AS flag
FROM production.products p INNER JOIN (
    SELECT o.customer_id, MIN(i.list_price) AS 'price'
    FROM sales.orders o INNER JOIN sales.order_items i
    ON o.order_id = i.order_id
    GROUP BY o.customer_id
) x ON x.price = p.list_price
INNER JOIN sales.orders o ON x.customer_id = o.customer_id
INNER JOIN sales.order_items i ON o.order_id = i.order_id
INNER JOIN production.products pp ON p.product_id = i.product_id
WHERE pp.product_id = p.product_id

-- Q15) Which product has been ordered more than 100 times?
SELECT p.product_name, COUNT(i.order_id) AS 'order count'
FROM sales.order_items i INNER JOIN production.products p
ON p.product_id = i.product_id
GROUP BY p.product_name
HAVING COUNT(order_id) > 100

-- Q16) Retrieve unique order_date values, sorted in ascending order.
SELECT DISTINCT order_date
FROM sales.orders
ORDER BY order_date ASC

-- Q17) Retrieve unique brand_id and category_id combinations.
SELECT DISTINCT brand_id, category_id
FROM production.products

-- Q18) Get all employee information with store_id = 1 and manager_id = 2, sorted ascending by first_name.
SELECT *
FROM sales.staffs
WHERE store_id = 1 AND manager_id = 2
ORDER BY first_name ASC

-- Q19) List the names of the 5 products with the highest price, for model_year = 2018.
SELECT p.product_name, x.list_price, p.model_year
FROM (
    SELECT DISTINCT TOP 5 list_price
    FROM production.products
    WHERE model_year = 2018
    ORDER BY list_price DESC
) x INNER JOIN production.products p
ON p.list_price = x.list_price
WHERE p.model_year = 2018
ORDER BY p.list_price DESC

-- Q20) Get all customers whose first_name's second-to-last character is 't' and zip_code starts with '11', sorted by first_name.
SELECT *
FROM sales.customers
WHERE first_name LIKE '%t_' AND zip_code LIKE '11%'
ORDER BY first_name

-- Q21) Return the total number of products whose names start with 'Trek' and are priced from 199.99 to 999.99.
SELECT COUNT(*) AS 'total products'
FROM production.products
WHERE product_name LIKE 'Trek%' AND list_price BETWEEN 199.99 AND 999.99

-- Q22) Return product name, total price and total quantity for each product with 'Ladies' in the name.
SELECT p.product_name,
       SUM(i.list_price * i.quantity) AS 'total price',
       SUM(i.quantity) AS 'total quantity'
FROM production.products p INNER JOIN sales.order_items i
ON p.product_id = i.product_id
WHERE p.product_name LIKE '%Ladies%'
GROUP BY p.product_name

-- Q23) Output orders with a total net value greater than 20,000
-- (net value = quantity * list_price * (1 - discount))
SELECT o.*, x.[net value]
FROM sales.orders o INNER JOIN (
    SELECT order_id, SUM(quantity * list_price * (1 - discount)) AS 'net value'
    FROM sales.order_items
    GROUP BY order_id
    HAVING SUM(quantity * list_price * (1 - discount)) > 20000
) x ON o.order_id = x.order_id

-- Q24) Get product_name, order_id (if any), quantity, and order_date.
SELECT p.product_name, o.order_id, o.order_date
FROM production.products p LEFT OUTER JOIN sales.order_items i
ON p.product_id = i.product_id LEFT OUTER JOIN sales.orders o
ON o.order_id = i.order_id

-- Q25) Get brand_name and average_list_price for all products with model_year = 2018.
SELECT b.brand_name, AVG(p.list_price) AS 'average price'
FROM production.brands b INNER JOIN production.products p
ON b.brand_id = p.brand_id
WHERE p.model_year = 2018
GROUP BY b.brand_name

-- Q26) Get order_id, customer_name, store_name, total_quantity, and total_net_value.
SELECT o.order_id, c.first_name + ' ' + c.last_name AS 'customer name', s.store_name,
       SUM(i.quantity) AS 'total quantity',
       SUM(i.quantity * i.list_price * (1 - i.discount)) AS 'total net value'
FROM sales.customers c INNER JOIN sales.orders o
ON c.customer_id = o.customer_id INNER JOIN sales.stores s
ON o.store_id = s.store_id INNER JOIN sales.order_items i
ON o.order_id = i.order_id
GROUP BY o.order_id, s.store_name, c.first_name + ' ' + c.last_name

-- Q27) Get products that have not been sold at any store, or are out of stock (quantity = 0).
SELECT DISTINCT p.product_name, s.store_name, 'products that have not been sold' AS flag
FROM production.products p LEFT OUTER JOIN sales.order_items i
ON p.product_id = i.product_id CROSS JOIN sales.stores s
WHERE i.order_id IS NULL
UNION
SELECT p.product_name, ss.store_name, 'products that are out of stock' AS flag
FROM production.products p INNER JOIN production.stocks s
ON p.product_id = s.product_id INNER JOIN sales.stores ss
ON ss.store_id = s.store_id
WHERE s.quantity = 0
