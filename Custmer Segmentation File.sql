/*
PROJECT: Customer Segmentation & RFM Analysis
TOOL: MySQL Workbench
DATABASE: customer_segmentation

OBJECTIVES:
1. Analyse customer purchasing behaviour.
2. Perform RFM analysis.
3. Segment customers.
4. Calculate customer lifetime value.
5. Analyse revenue and purchase frequency.
6. Generate business insights.
*/

-- Your first SQL query starts heres


USE marketing_db;
INSERT INTO customers (customer_id, customer_name, age, city, gender)
VALUES
(1, 'Rahul', 24, 'Delhi', 'Male'),
(2, 'Aisha', 27, 'Mumbai', 'Female'),
(3, 'Arjun', 31, 'Delhi', 'Male'),
(4, 'Priya', 22, 'Pune', 'Female'),
(5, 'Vikram', 29, 'Bangalore', 'Male');
SELECT * FROM customers;
SELECT customer_name, city
FROM customers;


SELECT *
FROM customers
WHERE age >25;


SELECT *
FROM customers
WHERE city IN ('Delhi','Mumbai');
SELECT *
FROM customers
WHERE age BETWEEN 25 AND 30;
SELECT *
FROM customers
WHERE customer_name LIKE 'A%';
SELECT *
FROM customers
WHERE city IS NULL
SELECT *
FROM customers
ORDER BY age ASC;
SELECT *
FROM customers
ORDER BY age DESC;
SELECT *
FROM customers
ORDER BY age DESC
LIMIT 3;
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT 
    MIN(age) AS youngest_age,
    MAX(age) AS oldest_age
FROM customers;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2)
    
);
INSERT INTO orders (order_id, customer_id, product, amount)
VALUES
(101, 1, 'Shampoo', 500),
(102, 2, 'Face Wash', 700),
(103, 1, 'Shampoo', 500),
(104, 3, 'Moisturizer', 900),
(105, 4, 'Face Wash', 700);
SELECT SUM(amount) AS total_sales
FROM orders;
SELECT
    product,
    SUM(amount) AS total_sales
FROM orders
GROUP BY product;
SELECT
    product,
    COUNT(*) AS number_of_orders
FROM orders
GROUP BY product;
SELECT
    product,
    AVG(amount) AS average_order_value
FROM orders
GROUP BY product;
SELECT
    product,
    SUM(amount) AS total_sales
FROM orders
GROUP BY product
HAVING SUM(amount) > 100;

    SELECT
customer_name,
    age,
    CASE
        WHEN age >= 30 THEN 'Senior'
        WHEN age >= 25 THEN 'Adult'
        ELSE 'Young'
    END AS age_segment

SELECT *
FROM customers
WHERE city IS NOT NULL;
SELECT
    customer_name,
    city,
    COALESCE(city, 'Unknown') AS city_fixed
FROM customers;


SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;
   SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL; 
SELECT
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;
    SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > 700;
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.amount > 600;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > 800;
SELECT
    c.customer_name,
    c.city,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.city = 'Delhi';
SELECT
    c.customer_name,
    c.city,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.city = 'Delhi'
  AND o.amount > 600;
  SELECT
    c.customer_name,
    c.city,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.city IN ('Delhi', 'Mumbai');
SELECT
    c.customer_name,
    c.city,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.city NOT IN ('Delhi', 'Mumbai');
SELECT AVG(age)
FROM customers;
SELECT
    customer_name,
    age
FROM customers
WHERE age > (
    SELECT AVG(age)
    FROM customers
);
SELECT MAX(age)
FROM customers;
SELECT
    customer_name,
    age
FROM customers
WHERE age = (
    SELECT MAX(age)
    FROM customers
);
SELECT AVG(amount)
FROM orders;
SELECT
    order_id,
    customer_id,
    product,
    amount
FROM orders
WHERE amount > (
    SELECT AVG(amount)
    FROM orders
);
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT AVG(total_spent) AS average_customer_spending
FROM (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.amount) AS total_spent
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) AS customer_totals;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > (
    SELECT AVG(total_spent)
    FROM (
        SELECT
            customer_id,
            SUM(amount) AS total_spent
        FROM orders
        GROUP BY customer_id
    ) AS customer_totals
);
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_spent,
    ROUND(AVG(o.amount), 2) AS avg_order_value
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spent,
    CASE
        WHEN COALESCE(SUM(o.amount), 0) >= 900
            THEN 'High Value'
        WHEN COALESCE(SUM(o.amount), 0) >= 700
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 3;
SELECT DISTINCT city
FROM customers;
SELECT COUNT(DISTINCT city) AS unique_cities
FROM customers;
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city;
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;
SELECT
    city,
    gender,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city, gender;
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_customers DESC;
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_customers DESC, city ASC;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > 800;
SELECT
    c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 1;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 2;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC, c.customer_name ASC
LIMIT 2;
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.amount BETWEEN 500 AND 800
SELECT
    customer_id,
    customer_name,
    city
FROM customers
WHERE customer_name LIKE 'R%';
SELECT
    customer_name,
    city
FROM customers
WHERE customer_name LIKE '%a';
SELECT
    customer_name,
    city
FROM customers
WHERE customer_name NOT LIKE 'R%';
SELECT c.customer_name, o.product, o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE c.customer_name LIKE 'R%';
SELECT c.customer_name, SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE c.customer_name LIKE 'R%'
   OR c.customer_name LIKE 'A%'
   OR c.customer_name LIKE 'P%'
GROUP BY c.customer_name
ORDER BY total_spending DESC;

SELECT c.customer_name, o.product, o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE c.customer_name LIKE 'R%'
ORDER BY o.amount DESC;
SELECT
    o.customer_id,
    o.product,
    o.amount
FROM orders o
WHERE o.amount > (
    SELECT AVG(o2.amount)
    FROM orders o2
    WHERE o2.customer_id = o.customer_id
);
SELECT customer_name AS name
FROM customers
UNION
SELECT product AS name
FROM orders;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.amount) AS total_spending
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_spending
WHERE total_spending > 700;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.amount) AS total_spending
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    total_spending,
    RANK() OVER (ORDER BY total_spending DESC) AS spending_rank
FROM customer_spending;
SELECT
    customer_id,
    order_id,
    product,
    amount,
    RANK() OVER (
        PARTITION BY customer_id
        ORDER BY amount DESC
    ) AS order_rank
FROM orders;
SELECT
    order_id,
    product,
    amount,
    SUM(amount) OVER (
        ORDER BY order_id
    ) AS running_total
FROM orders;
SELECT
    order_id,
    amount,
    AVG(amount) OVER (
        ORDER BY order_id
        ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
    ) AS moving_average
FROM orders;
SELECT
    c.customer_name,
    o.product,
    p.payment_method
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN payments p
    ON o.order_id = p.order_id;
    SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
    SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
    SELECT
    order_id,
    product,
    amount
FROM orders
WHERE amount > (
    SELECT AVG(amount)
    FROM orders
);
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.amount) AS total_spending
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_spending
WHERE total_spending > 700;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.amount) AS total_spending
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_spending
WHERE total_spending > 700;
CREATE VIEW customer_orders AS
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
    SELECT *
FROM customer_orders;
DELIMITER //

CREATE PROCEDURE GetHighValueOrders()
BEGIN
    SELECT *
    FROM orders
    WHERE amount > 600;
END //

DELIMITER ;
CALL GetHighValueOrders();
DELIMITER //

CREATE FUNCTION CalculateDiscount(amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN amount * 0.10;
END //

DELIMITER ;
DELIMITER //

CREATE FUNCTION CalculateDiscount(amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN amount * 0.10;
END //

DELIMITER ;
SELECT CalculateDiscount(1000) AS discount;
CREATE INDEX idx_orders_customer_id
ON orders(customer_id);
SHOW INDEXES FROM orders;
USE marketing_db;

SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    CASE
        WHEN COALESCE(SUM(o.amount), 0) >= 900
            THEN 'High Value'
        WHEN COALESCE(SUM(o.amount), 0) >= 700
            THEN 'Medium Value'
        WHEN COALESCE(SUM(o.amount), 0) > 0
            THEN 'Low Value'
        ELSE 'No Purchases'
    END AS customer_segment
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_orders DESC;
SELECT
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_order_value
FROM orders;
SELECT
    product,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_order_value
FROM orders
GROUP BY product
ORDER BY total_revenue DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(o.order_id) > 1;
SELECT
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;
SELECT
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spending DESC
LIMIT 3;
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
WITH product_revenue AS (
    SELECT
        product,
        SUM(amount) AS total_revenue
    FROM orders
    GROUP BY product
)
SELECT
    product,
    total_revenue,
    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER (),
        2
    ) AS revenue_percentage
FROM product_revenue
ORDER BY revenue_percentage DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    RANK() OVER (
        ORDER BY COALESCE(SUM(o.amount), 0) DESC
    ) AS customer_rank
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY customer_rank;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    RANK() OVER (
        ORDER BY COALESCE(SUM(o.amount), 0) DESC
    ) AS customer_rank
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY customer_rank;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_spending
FROM customer_spending
WHERE total_spending > 700
ORDER BY total_spending DESC;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_spending
FROM customer_spending
WHERE total_spending > 700
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    CASE
        WHEN COUNT(o.order_id) > 1 THEN 'Repeat Customer'
        WHEN COUNT(o.order_id) = 1 THEN 'One-Time Customer'
        ELSE 'No Purchases'
    END AS customer_type
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    CASE
        WHEN COUNT(o.order_id) > 1
             AND SUM(o.amount) >= 1000
            THEN 'Loyal High-Value Customer'

        WHEN SUM(o.amount) >= 900
            THEN 'High-Value Customer'

        WHEN SUM(o.amount) > 0
            THEN 'Regular Customer'

        ELSE 'No Purchases'
    END AS customer_segment

FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id

GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_spending
FROM customer_spending
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM customer_spending
)
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) = (
    SELECT MAX(customer_total)
    FROM (
        SELECT SUM(amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS spending_data
);
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    ROUND(
        COALESCE(SUM(o.amount), 0) * 100.0 /
        (SELECT SUM(amount) FROM orders),
        2
    ) AS revenue_percentage
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY revenue_percentage DESC;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name, c.city
)
SELECT
    customer_id,
    customer_name,
    city,
    total_spending
FROM customer_spending cs
WHERE total_spending > (
    SELECT AVG(cs2.total_spending)
    FROM customer_spending cs2
    WHERE cs2.city = cs.city
)
ORDER BY city, total_spending DESC;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
),
customer_ranking AS (
    SELECT
        customer_id,
        customer_name,
        total_spending,
        DENSE_RANK() OVER (
            ORDER BY total_spending DESC
        ) AS spending_rank
    FROM customer_spending
)
SELECT
    customer_id,
    customer_name,
    total_spending,
    spending_rank
FROM customer_ranking
WHERE spending_rank = 2;
SELECT
    c.customer_name,
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    DENSE_RANK() OVER (
        PARTITION BY c.city
        ORDER BY COALESCE(SUM(o.amount), 0) DESC
    ) AS city_rank
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY c.city, city_rank;
USE marketing_db;

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;
CREATE INDEX idx_product_amount
ON orders(product, amount);
SHOW INDEXES FROM orders;
EXPLAIN
SELECT *
FROM orders
WHERE product = 'Shampoo'
START TRANSACTION;

UPDATE orders
SET amount = 600
WHERE order_id = 101;

COMMIT;
START TRANSACTION;

UPDATE orders
SET amount = 900
WHERE order_id = 101;

ROLLBACK;
SELECT amount
FROM orders
WHERE order_id = 101;
START TRANSACTION;

UPDATE orders
SET amount = 600
WHERE order_id = 101;
SELECT amount
FROM orders
WHERE order_id = 101;
ROLLBACK;
SELECT 
    amount
FROM
    orders
WHERE
    order_id = 101;
    ROLLBACK;
    SELECT amount
FROM orders
WHERE order_id = 101;
SELECT @@autocommit;
SELECT @@in_transaction;
UPDATE orders
SET amount = 500
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id IN (101, 102);
START TRANSACTION;
UPDATE orders
SET amount = 600
WHERE order_id = 101;
SAVEPOINT checkpoint1;
UPDATE orders
SET amount = 900
WHERE order_id = 102;
ROLLBACK TO SAVEPOINT checkpoint1;
COMMIT;
SELECT * FROM orders;
USE marketing_db;

UPDATE orders
SET amount = 500
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id IN (101, 102);
START TRANSACTION;
UPDATE orders
SET amount = 600
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id = 101;
SAVEPOINT checkpoint1;
UPDATE orders
SET amount = 900
WHERE order_id = 102;
ROLLBACK TO SAVEPOINT checkpoint1;
SELECT order_id, amount
FROM orders
WHERE order_id IN (101, 102)
ORDER BY order_id;
COMMIT;
UPDATE orders
SET amount = 500
WHERE order_id = 101;
SELECT order_id, amount
FROM orders
WHERE order_id IN (101, 102)
ORDER BY order_id;
CREATE VIEW order_summary AS
SELECT order_id, product, amount
FROM orders;
SELECT * FROM order_summary;
SELECT *
FROM order_summary
WHERE amount > 500;
SELECT SUM(amount) AS total_revenue
FROM order_summary;
DROP VIEW order_summary;
CREATE USER 'test_employee'@'localhost'
IDENTIFIED BY 'Test12345';
GRANT SELECT ON marketing_db.customers
TO 'test_employee'@'localhost';
GRANT INSERT ON marketing_db.customers
TO 'test_employee'@'localhost';
SHOW GRANTS FOR 'test_employee'@'localhost';
REVOKE INSERT ON marketing_db.customers
FROM 'test_employee'@'localhost';
SHOW GRANTS FOR 'test_employee'@'localhost';
REVOKE ALL PRIVILEGES ON marketing_db.customers
FROM 'test_employee'@'localhost';
SHOW GRANTS FOR 'test_employee'@'localhost';
DROP USER 'test_employee'@'localhost';
SELECT
    order_id,
    amount,
    LAG(amount, 1) OVER (ORDER BY order_id) AS previous_amount
FROM orders;
SELECT
    order_id,
    amount,
    LEAD(amount, 1) OVER (ORDER BY order_id) AS next_amount
FROM orders;
SELECT
    order_id,
    amount,
    FIRST_VALUE(amount) OVER (ORDER BY order_id) AS first_amount
FROM orders;
SELECT
    order_id,
    amount,
    LAST_VALUE(amount) OVER (
        ORDER BY order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS last_amount
FROM orders;
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
),

average_spending AS (
    SELECT AVG(total_spending) AS avg_spending
    FROM customer_spending
)

SELECT *
FROM customer_spending;
WITH customer_spending AS (
    SELECT customer_id, SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
),
average_spending AS (
    SELECT AVG(total_spending) AS avg_spending
    FROM customer_spending
)
SELECT
    cs.customer_id,
    cs.total_spending,
    av.avg_spending
FROM customer_spending cs
CROSS JOIN average_spending av
WHERE cs.total_spending > av.avg_spending;
WITH RECURSIVE number_series AS (
    SELECT 1 AS number

    UNION ALL

    SELECT number + 1
    FROM number_series
    WHERE number < 10
)
SELECT * FROM number_series;
SELECT
    SUM(
        CASE
            WHEN product = 'Shampoo' THEN amount
            ELSE 0
        END
    ) AS shampoo_revenue
FROM orders;
SELECT
    COUNT(
        CASE
            WHEN product = 'Shampoo' THEN 1
        END
    ) AS shampoo_orders
FROM orders;
SELECT
    COUNT(CASE WHEN amount > 600 THEN 1 END) AS high_value_orders,
    SUM(CASE WHEN amount > 600 THEN amount ELSE 0 END) AS high_value_revenue
FROM orders;
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
    SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
SELECT
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
    SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.amount) > 800;
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
    AND o.amount > 600;
    EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;
EXPLAIN
SELECT *
FROM orders
WHERE amount > 500;
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;
EXPLAIN
SELECT *
FROM orders
WHERE product BETWEEN 'Face Wash' AND 'Shampoo';
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;
CREATE TEMPORARY TABLE high_value_orders AS
SELECT order_id, customer_id, product, amount
FROM orders
WHERE amount > 600;
SELECT * FROM high_value_orders;
SELECT SUM(amount) AS total_revenue
FROM high_value_orders;
SELECT SUM(amount) AS original_total_revenue
FROM orders;
DROP TEMPORARY TABLE high_value_orders;
CREATE TABLE order_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    action_name VARCHAR(50),
    action_time DATETIME
);
DELIMITER //

CREATE TRIGGER after_order_insert
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    INSERT INTO order_audit
    (order_id, action_name, action_time)
    VALUES
    (NEW.order_id, 'New Order Added', NOW());
END //

DELIMITER ;
INSERT INTO orders (order_id, customer_id, product, amount)
VALUES (106, 5, 'Shampoo', 800);
SELECT * FROM order_audit;
DELETE FROM orders
WHERE order_id = 106;
SELECT * FROM orders
WHERE order_id = 106;
SELECT * FROM order_audit;
DELETE FROM order_audit
WHERE audit_id = 1;
SELECT * FROM order_audit;
SHOW VARIABLES LIKE 'event_scheduler';
CREATE TABLE daily_activity (
    activity_id INT AUTO_INCREMENT PRIMARY KEY,
    activity_name VARCHAR(100),
    activity_date DATETIME
);
CREATE EVENT daily_marketing_activity
ON SCHEDULE EVERY 1 DAY
DO
    INSERT INTO daily_activity (activity_name, activity_date)
    VALUES ('Daily Marketing Report', NOW());
    SHOW EVENTS FROM marketing_db;
    SELECT * FROM daily_activity;
    SHOW EVENTS FROM marketing_db;
    DROP EVENT daily_marketing_activity;
    CREATE TABLE customer_preferences (
    customer_id INT,
    preferences JSONINSERT INTO customer_preferences (customer_id, preferences)
VALUES
(1, '{"name": "Rahul", "city": "Delhi", "interest":
);
 "Skincare"}');
 INSERT INTO customer_preferences (customer_id, preferences)
VALUES
(1, '{"name": "Rahul", "city": "Delhi", "interest": "Skincare"}');
SELECT * FROM customer_preferences;
SELECT
    JSON_EXTRACT(preferences, '$.name') AS customer_name
FROM customer_preferences;
SELECT
    JSON_EXTRACT(preferences, '$.city') AS customer_city
FROM customer_preferences;
SELECT
    JSON_UNQUOTE(JSON_EXTRACT(preferences, '$.name')) AS customer_name
FROM customer_preferences;
SELECT
    JSON_UNQUOTE(JSON_EXTRACT(preferences, '$.name')) AS name,
    JSON_UNQUOTE(JSON_EXTRACT(preferences, '$.city')) AS city,
    JSON_UNQUOTE(JSON_EXTRACT(preferences, '$.interest')) AS interest
FROM customer_preferences;
UPDATE customer_preferences
SET preferences = JSON_SET(preferences, '$.age', 25)
WHERE customer_id = 1;
SELECT * FROM customer_preferences;
SELECT
    customer_id,
    JSON_EXTRACT(preferences, '$.age') AS age
FROM customer_preferences;
SELECT preferences
FROM customer_preferences
WHERE customer_id = 1;
SET SQL_SAFE_UPDATES = 0;
UPDATE customer_preferences
SET preferences = JSON_SET(preferences, '$.age', 25)
WHERE customer_id = 1;
SELECT
    customer_id,
    JSON_EXTRACT(preferences, '$.age') AS age
FROM customer_preferences;
UPDATE customer_preferences
SET preferences = JSON_REMOVE(preferences, '$.age')
WHERE customer_id = 1;
SELECT preferences
FROM customer_preferences
WHERE customer_id = 1;
SELECT
    JSON_CONTAINS(preferences, '"Skincare"', '$.interest') AS result
FROM customer_preferences
WHERE customer_id = 1;
SELECT JSON_ARRAY('Skincare', 'Haircare', 'Makeup') AS customer_interests;
SELECT JSON_OBJECT(
    'name', 'Rahul',
    'city', 'Delhi',
    'interest', 'Skincare'
) AS customer_details;

SELECT NOW();
SELECT CURDATE();
SELECT CURTIME();
SELECT YEAR('2026-11-06');
SELECT MONTH('2026-11-06');
SELECT DAY('2026-11-06');
SELECT DATEDIFF('2026-11-10', '2026-11-06');
SELECT DATE_ADD('2026-11-06', INTERVAL 7 DAY);
SELECT DATE_SUB('2026-11-06', INTERVAL 7 DAY);
SELECT DATE_FORMAT('2026-11-06', '%d %M %Y');
SELECT
    product,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY product;
SELECT
    c.customer_id,
    c.name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC;
DESCRIBE customers;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
SELECT
    product,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY product
HAVING SUM(amount) > 900;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    CASE
        WHEN COALESCE(SUM(o.amount), 0) >= 900 THEN 'High Value'
        WHEN COALESCE(SUM(o.amount), 0) >= 700 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS spending
);
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_spending
ORDER BY total_spending DESC;
SELECT
    customer_id,
    total_spending,
    RANK() OVER (ORDER BY total_spending DESC) AS spending_rank
FROM (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
) AS customer_data;
SELECT
    customer_id,
    total_spending,
    DENSE_RANK() OVER (
        ORDER BY total_spending DESC
    ) AS spending_rank
FROM (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
) AS customer_data;
SELECT
    c.customer_name,
    c.city,
    SUM(o.amount) AS total_spending,
    DENSE_RANK() OVER (
        PARTITION BY c.city
        ORDER BY SUM(o.amount) DESC
    ) AS city_rank
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city;
SELECT
    order_id,
    amount,
    LAG(amount) OVER (ORDER BY order_id) AS previous_amount
FROM orders;
SELECT
    order_id,
    amount,
    LEAD(amount) OVER (ORDER BY order_id) AS next_amount
FROM orders;
SELECT
    order_id,
    amount,
    SUM(amount) OVER (
        ORDER BY order_id
    ) AS running_total
FROM orders;
SELECT
    SUM(CASE
        WHEN product = 'Shampoo' THEN amount
        ELSE 0
    END) AS shampoo_revenue,

    SUM(CASE
        WHEN product = 'Face Wash' THEN amount
        ELSE 0
    END) AS facewash_revenue
FROM orders;
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(o.order_id) > 1;
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING SUM(o.amount) > 800;
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.amount) AS total_spending
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name
)

SELECT
    customer_id,
    customer_name,
    total_spending,
    RANK() OVER (
        ORDER BY total_spending DESC
    ) AS customer_rank
FROM customer_spending;
SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS CLV
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY CLV DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;
    SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    CASE
        WHEN COALESCE(SUM(o.amount), 0) >= 1000
            THEN 'High Spender'
        WHEN COALESCE(SUM(o.amount), 0) >= 500
            THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS customer_segment
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;
    SELECT SUM(amount) AS total_revenue
FROM orders;
SELECT COUNT(order_id) AS total_orders
FROM orders;
SELECT AVG(amount) AS average_order_value
FROM orders;
SELECT MAX(amount) AS highest_order_amount
FROM orders;
SELECT MIN(amount) AS lowest_order_amount
FROM orders;
SELECT
    product,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY product;
SELECT
    product,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY product
ORDER BY total_revenue DESC;
SELECT
    product,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 2;
SELECT
    product,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY product
HAVING SUM(amount) > 900;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 2;
SELECT
    customer_name,
    total_spending,
    CASE
        WHEN total_spending >= 900 THEN 'High Value'
        WHEN total_spending >= 700 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category
FROM (
    SELECT
        c.customer_name,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) AS customer_summary
ORDER BY total_spending DESC;
SELECT
    product,
    SUM(amount) AS product_revenue,
    ROUND(
        SUM(amount) * 100.0 / (SELECT SUM(amount) FROM orders),
        2
    ) AS revenue_percentage
FROM orders
GROUP BY product
ORDER BY revenue_percentage DESC;
SELECT
    product,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY product
ORDER BY tot
al_orders DESC
SELECT
    product,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY product
ORDER BY total_orders DESC
LIMIT 1;
LIMIT 1;
SELECT
    product,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS average_order_value
FROM orders
GROUP BY product
ORDER BY total_revenue DESC;
SELECT
    customer_name,
    total_spending
FROM (
    SELECT
        c.customer_name,
        SUM(o.amount) AS total_spending
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) AS customer_summary
WHERE total_spending > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS average_spending
);
SELECT
    c.customer_name,
    SUM(o.amount) AS customer_revenue,
    ROUND(
        SUM(o.amount) * 100.0 /
        (SELECT SUM(amount) FROM orders),
        2
    ) AS revenue_percentage
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY revenue_percentage DESC;
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.product = 'Face Wash';
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.product = 'Shampoo';
SELECT
    c.customer_name,
    o.product,
    o.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.product = 'Moisturizer';
SELECT
    c.customer_name,
    GROUP_CONCAT(o.product) AS purchased_products
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(DISTINCT o.product) AS different_products
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS purchase_frequency
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY purchase_frequency DESC;
SELECT
    customer_name,
    total_orders,
    CASE
        WHEN total_orders > 1 THEN 'Repeat Customer'
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'No Purchase'
    END AS customer_type
FROM (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS total_orders
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) AS customer_summary;
SELECT
    ROUND(
        COUNT(CASE WHEN total_orders > 1 THEN 1 END)
        * 100.0 / COUNT(CASE WHEN total_orders > 0 THEN 1 END),
        2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
) AS customer_summary;
SELECT
    CASE
        WHEN COUNT(o.order_id) > 0 THEN 'Purchased'
        ELSE 'Not Purchased'
    END AS purchase_status,
    COUNT(DISTINCT c.customer_id) AS total_customers
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id
SELECT
    purchase_status,
    COUNT(*) AS total_customers
FROM (
    SELECT
        c.customer_id,
        CASE
            WHEN COUNT(o.order_id) > 0 THEN 'Purchased'
            ELSE 'Not Purchased'
        END AS purchase_status
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
) AS customer_status
GROUP BY purchase_status;
SELECT
    (COUNT(DISTINCT o.customer_id) * 100.0 / COUNT(DISTINCT c.customer_id))
    AS purchase_rate
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
SELECT
    COUNT(DISTINCT CASE WHEN o.order_id IS NULL THEN c.customer_id END)
    * 100.0 / COUNT(DISTINCT c.customer_id) AS non_purchase_rate
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
SELECT
    customer_name,
    total_spending,
    DENSE_RANK() OVER (ORDER BY total_spending DESC) AS customer_rank
FROM (
    SELECT
        c.customer_name,
        COALESCE(SUM(o.amount), 0) AS total_spending
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) AS customer_summary;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 3;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > 700;
SELECT
    purchase_status,
    COUNT(*) AS total_customers
FROM (
    SELECT
        c.customer_id,
        CASE
            WHEN COUNT(o.order_id) > 0 THEN 'Purchased'
            ELSE 'Not Purchased'
        END AS purchase_status
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
) AS customer_status
GROUP BY purchase_status;
SELECT
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city;
SELECT
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;
SELECT
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC
LIMIT 1;
SELECT
    c.city,
    COALESCE(SUM(o.amount), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.amount) > 1000
ORDER BY total_revenue DESC;
SELECT
    c.city,
    AVG(o.amount) AS avg_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY avg_revenue DESC;
SELECT
    c.customer_name,
    SUM(o.amount) AS customer_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
SELECT
    c.customer_name,
    SUM(o.amount) AS customer_revenue,
    (SUM(o.amount) / (SELECT SUM(amount) FROM orders)) * 100
        AS revenue_contribution_percentage
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
SELECT
    product,
    COALESCE(SUM(amount), 0) AS total_revenue
FROM orders
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 1;
SELECT
    product,
    SUM(amount) AS total_revenue,
    ROUND(
        (SUM(amount) / (SELECT SUM(amount) FROM orders)) * 100,
        2
    ) AS revenue_contribution_percentage
FROM orders
GROUP BY product
ORDER BY total_revenue DESC;
SELECT
    c.customer_name,
    COUNT(DISTINCT o.product) AS distinct_products
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.product) > 1;
SELECT
    c.customer_name,
    COUNT(DISTINCT o.product) AS distinct_products
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.product) = 1;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    CASE
        WHEN COUNT(o.order_id) > 1 THEN 'Repeat Customer'
        WHEN COUNT(o.order_id) = 1 THEN 'One-Time Customer'
        ELSE 'Non-Purchasing Customer'
    END AS customer_status
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 1
) AS repeat_list;
SELECT COUNT(DISTINCT customer_id) AS purchasing_customers
FROM orders;
SELECT
    ROUND(
        (
            SELECT COUNT(*)
            FROM (
                SELECT customer_id
                FROM orders
                GROUP BY customer_id
                HAVING COUNT(order_id) > 1
            ) AS repeat_list
        ) * 100.0 /
        (
            SELECT COUNT(DISTINCT customer_id)
            FROM orders
        ),
        2
    ) AS repeat_customer_percentage;
    SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
CASE
    WHEN COALESCE(SUM(o.amount), 0) >= 900 THEN 'High Spender'
    WHEN COALESCE(SUM(o.amount), 0) >= 700 THEN 'Medium Spender'
    WHEN COALESCE(SUM(o.amount), 0) > 0 THEN 'Low Spender'
    ELSE 'Non-Purchasing Customer'
END AS customer_category
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    CASE
        WHEN COALESCE(SUM(o.amount), 0) >= 900
            THEN 'High Spender'
        WHEN COALESCE(SUM(o.amount), 0) >= 700
            THEN 'Medium Spender'
        WHEN COALESCE(SUM(o.amount), 0) > 0
            THEN 'Low Spender'
        ELSE 'Non-Purchasing Customer'
    END AS customer_category
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS customer_lifetime_value
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY customer_lifetime_value DESC;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 3;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COALESCE(SUM(o.amount), 0) >
(
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS customer_average
);
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_revenue,
    ROUND(
        (COALESCE(SUM(o.amount), 0) /
        (SELECT SUM(amount) FROM orders)) * 100,
        2
    ) AS revenue_contribution_percentage
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;
SELECT
    product,
    AVG(amount) AS avg_product_amount
FROM orders
GROUP BY product
ORDER BY avg_product_amount DESC;
SELECT
    product,
    COUNT(*) AS total_orders
FROM orders
GROUP BY product
ORDER BY total_orders DESC;
SELECT
    c.customer_name
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.product = 'Face Wash';
SELECT
    c.customer_name
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.product = 'Shampoo';
SELECT DISTINCT
    c.customer_name
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.product = 'Moisturizer';
SELECT
    product,
    SUM(amount) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(amount) DESC
    ) AS product_rank
FROM orders
GROUP BY product;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    RANK() OVER (
        ORDER BY COUNT(o.order_id) DESC
    ) AS purchase_rank
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    RANK() OVER (
        ORDER BY COALESCE(SUM(o.amount), 0) DESC
    ) AS spending_rank
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending,
    AVG(o.amount) AS avg_order_value
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
 SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > 700;
SELECT
    c.customer_name,
    AVG(o.amount) AS avg_order_value
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING AVG(o.amount) > 600;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) = 0;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) = 1;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) < 800;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) BETWEEN 700 AND 1000;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) < 700
    OR SUM(o.amount) > 1000;
    SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) = 700
    OR SUM(o.amount) = 900;
    SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) NOT BETWEEN 700 AND 900;
SELECT
    customer_name
FROM customers
WHERE customer_name LIKE 'A%';
SELECT
    customer_name
FROM customers
WHERE customer_name LIKE '%a';
SELECT
    customer_name
FROM customers
WHERE customer_name LIKE '%a%';
SELECT
    customer_name
FROM customers
WHERE LENGTH(customer_name) = 5;
SELECT
    UPPER(customer_name) AS uppercase_name
FROM customers;
SELECT
    TRIM(customer_name) AS clean_customer_name
FROM customers;
SELECT
    LEFT(customer_name, 3) AS first_three_characters
FROM customers;
SELECT
    MID(customer_name, 2, 3) AS middle_characters
FROM customers;
SELECT
    customer_name,
    LOCATE('a', customer_name) AS letter_position
FROM customers;
SELECT
    customer_name,
    LENGTH(customer_name) AS total_characters
FROM customers;
SELECT
    customer_name
FROM customers
WHERE LENGTH(customer_name) > 5;
SELECT
    LOWER(customer_name) AS lowercase_name
FROM customers;
SELECT
    UPPER(customer_name) AS uppercase_name
FROM customers;
SELECT
    customer_name
FROM customers
WHERE customer_name LIKE '%a';
SELECT
    customer_name
FROM customers
WHERE customer_name LIKE 'P%';
SELECT DISTINCT amount
FROM orders
ORDER BY amount DESC
LIMIT 1 OFFSET 1;
SELECT DISTINCT amount
FROM orders
ORDER BY amount DESC
LIMIT 1 OFFSET 2;
SELECT DISTINCT amount
FROM orders
ORDER BY amount DESC
LIMIT 2;
SELECT DISTINCT amount
FROM orders
ORDER BY amount ASC
LIMIT 1;
SELECT
    order_id,
    product,
    amount
FROM orders
WHERE amount > (
    SELECT AVG(amount)
    FROM orders
);
SELECT c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
SELECT c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 1;
SELECT
    c.customer_name,
    COALESCE(AVG(o.amount), 0) AS average_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    c.customer_name,
    COALESCE(SUM(o.amount), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 1 OFFSET 1;
SELECT
    c.customer_name,
    SUM(o.amount) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS customer_spending
);
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 1;
USE marketing_db;

SELECT * FROM customers LIMIT 10;

SELECT * FROM orders LIMIT 10;
CREATE DATABASE customer_segmentation;
USE customer_segmentation;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    registration_date DATE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    purchase_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
SHOW TABLES;
INSERT INTO customers
(customer_id, customer_name, gender, age, city, registration_date)
VALUES
(1, 'Rahul Sharma', 'Male', 25, 'Delhi', '2024-01-15'),
(2, 'Priya Verma', 'Female', 28, 'Mumbai', '2024-02-10'),
(3, 'Arjun Mehta', 'Male', 32, 'Pune', '2024-03-05'),
(4, 'Aisha Khan', 'Female', 24, 'Bangalore', '2024-03-20'),
(5, 'Rohan Gupta', 'Male', 29, 'Hyderabad', '2024-04-12'),
(6, 'Sneha Patel', 'Female', 27, 'Ahmedabad', '2024-05-08'),
(7, 'Vikram Singh', 'Male', 35, 'Jaipur', '2024-06-18'),
(8, 'Neha Joshi', 'Female', 23, 'Dehradun', '2024-07-22'),
(9, 'Karan Malhotra', 'Male', 31, 'Chandigarh', '2024-08-14'),
(10, 'Ananya Das', 'Female', 26, 'Kolkata', '2024-09-01');
SELECT * FROM customers;
INSERT INTO products
(product_id, product_name, category, price)
VALUES
(101, 'Shampoo', 'Hair Care', 450.00),
(102, 'Face Wash', 'Skin Care', 300.00),
(103, 'Moisturizer', 'Skin Care', 550.00),
(104, 'Sunscreen', 'Skin Care', 400.00),
(105, 'Conditioner', 'Hair Care', 350.00),
(106, 'Body Lotion', 'Body Care', 500.00),
(107, 'Serum', 'Skin Care', 750.00),
(108, 'Hair Oil', 'Hair Care', 250.00),
(109, 'Body Wash', 'Body Care', 380.00),
(110, 'Face Scrub', 'Skin Care', 320.00);
SELECT * FROM products;
INSERT INTO orders
(order_id, customer_id, order_date, order_status)
VALUES
(1001, 1, '2024-02-10', 'Delivered'),
(1002, 2, '2024-03-15', 'Delivered'),
(1003, 3, '2024-04-20', 'Delivered'),
(1004, 4, '2024-05-12', 'Delivered'),
(1005, 5, '2024-06-18', 'Delivered'),
(1006, 1, '2024-08-05', 'Delivered'),
(1007, 6, '2024-08-22', 'Delivered'),
(1008, 7, '2024-09-10', 'Delivered'),
(1009, 8, '2024-10-15', 'Delivered'),
(1010, 9, '2024-11-20', 'Delivered'),
(1011, 2, '2025-01-12', 'Delivered'),
(1012, 3, '2025-02-18', 'Delivered'),
(1013, 1, '2025-03-05', 'Delivered'),
(1014, 4, '2025-04-10', 'Delivered'),
(1015, 5, '2025-05-15', 'Delivered'),
(1016, 6, '2025-06-20', 'Delivered'),
(1017, 7, '2025-07-25', 'Delivered'),
(1018, 8, '2025-08-12', 'Delivered'),
(1019, 9, '2025-09-18', 'Delivered'),
(1020, 10, '2025-10-22', 'Delivered');
SELECT * FROM orders;
INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, purchase_price)
VALUES
(1, 1001, 101, 2, 450),
(2, 1002, 102, 1, 300),
(3, 1003, 103, 1, 550),
(4, 1004, 104, 2, 400),
(5, 1005, 105, 1, 350),
(6, 1006, 101, 1, 450),
(7, 1007, 106, 2, 500),
(8, 1008, 107, 1, 750),
(9, 1009, 108, 2, 250),
(10, 1010, 109, 1, 380),
(11, 1011, 102, 2, 300),
(12, 1012, 103, 2, 550),
(13, 1013, 110, 1, 320),
(14, 1014, 104, 1, 400),
(15, 1015, 105, 2, 350),
(16, 1016, 106, 1, 500),
(17, 1017, 107, 2, 750),
(18, 1018, 108, 1, 250),
(19, 1019, 109, 2, 380),
(20, 1020, 110, 2, 320);
SELECT * FROM order_items;
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.purchase_price
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;
    SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.purchase_price) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spending DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(oi.quantity * oi.purchase_price), 0) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING total_spending = 0;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS purchase_frequency
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY purchase_frequency DESC;
SELECT
    ROUND(
        SUM(oi.quantity * oi.purchase_price) /
        COUNT(DISTINCT o.order_id), 2
    ) AS average_order_value
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id;
    SELECT
    p.category,
    SUM(oi.quantity * oi.purchase_price) AS total_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;
SELECT
    c.customer_name,
    SUM(oi.quantity * oi.purchase_price) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;
SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_purchase_date
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY last_purchase_date DESC;
SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_purchase_date,
    DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency_days
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY recency_days ASC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS frequency,
    SUM(oi.quantity * oi.purchase_price) AS monetary
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY monetary DESC;
SELECT
    c.customer_id,
    c.customer_name,
    DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency,
    COUNT(DISTINCT o.order_id) AS frequency,
    SUM(oi.quantity * oi.purchase_price) AS monetary
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY monetary DESC;
WITH rfm AS (
    SELECT
        c.customer_id,
        c.customer_name,
        DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.quantity * oi.purchase_price) AS monetary
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        c.customer_id,
        c.customer_name
),

rfm_scores AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY recency DESC) AS R_score,

NTILE(5) OVER (ORDER BY frequency ASC) AS F_score,

NTILE(5) OVER (ORDER BY monetary ASC) AS M_score
        
	
    FROM rfm
)

SELECT *,
    CONCAT(R_score, F_score, M_score) AS RFM_score
FROM rfm_scores
ORDER BY monetary DESC;
WITH rfm AS (
    SELECT
        c.customer_id,
        c.customer_name,
        DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.quantity * oi.purchase_price) AS monetary
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
),

rfm_scores AS (
    SELECT *,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY recency DESC) * 4) + 1) AS R_score,

LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY frequency ASC) * 4) + 1) AS F_score,

LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY monetary ASC) * 4) + 1) AS M_score
        
        
    FROM rfm
)

SELECT *,
    CONCAT(R_score, F_score, M_score) AS RFM_score,
    CASE
        WHEN R_score >= 4 AND F_score >= 4 AND M_score >= 4
            THEN 'Champions'
        WHEN F_score >= 4
            THEN 'Loyal Customers'
        WHEN R_score >= 4 AND F_score >= 2
            THEN 'Potential Loyalists'
        WHEN R_score <= 2 AND F_score >= 3
            THEN 'At Risk'
        ELSE 'Lost Customers'
    END AS customer_segment
FROM rfm_scores
ORDER BY monetary DESC;
WITH rfm AS (
    SELECT
        c.customer_id,
        c.customer_name,
        DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.quantity * oi.purchase_price) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
),
rfm_scores AS (
    SELECT *,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY recency DESC) * 4) + 1) AS R_score,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY frequency ASC) * 4) + 1) AS F_score,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY monetary ASC) * 4) + 1) AS M_score
    FROM rfm
),
customer_segments AS (
    SELECT *,
        CASE
            WHEN R_score >= 4 AND F_score >= 4 AND M_score >= 4 THEN 'Champions'
            WHEN F_score >= 4 THEN 'Loyal Customers'
            WHEN R_score >= 4 AND F_score >= 2 THEN 'Potential Loyalists'
            WHEN R_score <= 2 AND F_score >= 3 THEN 'At Risk'
            ELSE 'Lost Customers'
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    SUM(monetary) AS total_revenue
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_revenue DESC;
customer_segments AS (
    SELECT *,
        CASE
            ...
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    SUM(monetary) AS total_revenue,
    ROUND(AVG(monetary), 2) AS avg_revenue_per_customer
FROM customer_segments
GROUP BY customer_segment
ORDER BY avg_revenue_per_customer DESC;
USE customer_segmentation;

WITH rfm AS (
    SELECT
        c.customer_id,
        c.customer_name,
        DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.quantity * oi.purchase_price) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
),
rfm_scores AS (
    SELECT *,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY recency DESC) * 4) + 1) AS R_score,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY frequency ASC) * 4) + 1) AS F_score,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY monetary ASC) * 4) + 1) AS M_score
    FROM rfm
),
customer_segments AS (
    SELECT *,
        CASE
            WHEN R_score >= 4 AND F_score >= 4 AND M_score >= 4 THEN 'Champions'
            WHEN F_score >= 4 THEN 'Loyal Customers'
            WHEN R_score >= 4 AND F_score >= 2 THEN 'Potential Loyalists'
            WHEN R_score <= 2 AND F_score >= 3 THEN 'At Risk'
            ELSE 'Lost Customers'
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    SUM(frequency) AS total_orders,
    SUM(monetary) AS total_revenue,
    ROUND(AVG(monetary), 2) AS avg_revenue_per_customer
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_orders DESC;
WITH rfm AS (
    SELECT
        c.customer_id,
        c.customer_name,
        DATEDIFF('2026-12-01', MAX(o.order_date)) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.quantity * oi.purchase_price) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
),
rfm_scores AS (
    SELECT *,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY recency DESC) * 4) + 1) AS R_score,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY frequency ASC) * 4) + 1) AS F_score,
        LEAST(5, CEIL(PERCENT_RANK() OVER (ORDER BY monetary ASC) * 4) + 1) AS M_score
    FROM rfm
),
customer_segments AS (
    SELECT *,
        CASE
            WHEN R_score >= 4 AND F_score >= 4 AND M_score >= 4 THEN 'Champions'
            WHEN F_score >= 4 THEN 'Loyal Customers'
            WHEN R_score >= 4 AND F_score >= 2 THEN 'Potential Loyalists'
            WHEN R_score <= 2 AND F_score >= 3 THEN 'At Risk'
            ELSE 'Lost Customers'
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS customer_percentage
FROM customer_segments
GROUP BY customer_segment;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS purchase_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.purchase_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY purchase_month
ORDER BY purchase_month;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS purchase_month,
    SUM(oi.quantity * oi.purchase_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY purchase_month
ORDER BY total_revenue DESC
LIMIT 1;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS purchase_month,
    SUM(oi.quantity * oi.purchase_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY purchase_month
ORDER BY total_revenue ASC
LIMIT 1;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS purchase_month,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY purchase_month
ORDER BY total_orders DESC
LIMIT 1;
SELECT
    ROUND(AVG(monthly_revenue), 2) AS average_monthly_revenue
FROM (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS purchase_month,
        SUM(oi.quantity * oi.purchase_price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY purchase_month
) AS monthly_sales;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;
SELECT
    total_orders,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS customer_percentage
FROM (
    SELECT
        c.customer_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
) AS customer_frequency
GROUP BY total_orders
ORDER BY total_orders DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.purchase_price) AS lifetime_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY lifetime_value DESC;
SELECT
    ROUND(AVG(customer_value), 2) AS average_customer_lifetime_value
FROM (
    SELECT
        c.customer_id,
        SUM(oi.quantity * oi.purchase_price) AS customer_value
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id
) AS customer_values;
SELECT
    c.customer_name,
    SUM(oi.quantity * oi.purchase_price) AS customer_revenue,
    ROUND(
        SUM(oi.quantity * oi.purchase_price) * 100.0 /
        (SELECT SUM(quantity * purchase_price) FROM order_items),
        2
    ) AS revenue_percentage
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY customer_revenue DESC;
SELECT
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.purchase_price) AS total_revenue,
    ROUND(
        SUM(oi.quantity * oi.purchase_price) /
        COUNT(DISTINCT c.customer_id), 2
    ) AS revenue_per_customer,
    ROUND(
        COUNT(DISTINCT o.order_id) /
        COUNT(DISTINCT c.customer_id), 2
    ) AS orders_per_customer
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id;
    