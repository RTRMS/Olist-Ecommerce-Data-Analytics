use olist_ecommerce;
LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
);

SELECT COUNT(*) FROM orders;

SHOW WARNINGS LIMIT 10;

USE olist_ecommerce;

CREATE TABLE customers (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix VARCHAR(10),
    customer_city VARCHAR(100),
    customer_state VARCHAR(5)
);

LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM customers;


CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);

LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM order_items;

CREATE TABLE products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM products;

CREATE TABLE sellers (
    seller_id VARCHAR(50),
    seller_zip_code_prefix VARCHAR(10),
    seller_city VARCHAR(100),
    seller_state VARCHAR(5)
);

LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM sellers;

CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(10,2)
);

LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select count(*) from order_payments;

CREATE TABLE order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);
LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM order_reviews;

CREATE TABLE category_translation (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);

LOAD DATA LOCAL INFILE
'C:/Users/roopt/OneDrive/Desktop/Ecommerce data analytics/product_category_name_translation.csv'
INTO TABLE category_translation
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM category_translation;

USE olist_ecommerce;

SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,

    (SELECT COUNT(*) FROM customers) AS total_customers,

    (SELECT ROUND(SUM(payment_value), 2)
     FROM order_payments) AS total_revenue,

    (SELECT COUNT(DISTINCT order_id)
     FROM order_payments) AS paid_orders,

    (SELECT ROUND(
        SUM(payment_value) / COUNT(DISTINCT order_id), 2
     )
     FROM order_payments) AS average_order_value,

    (SELECT ROUND(
        100.0 * SUM(order_status = 'delivered') / COUNT(*), 2
     )
     FROM orders) AS delivered_percentage;
     
     SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(p.payment_value), 2) AS monthly_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;

SELECT
    p.product_category_name AS category,

    SUM(oi.price) AS total_revenue,

    COUNT(oi.product_id) AS items_sold

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY total_revenue DESC

LIMIT 10;

SELECT
    p.product_category_name AS category,

    SUM(oi.price) AS total_revenue,

    COUNT(oi.product_id) AS items_sold

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY total_revenue DESC

LIMIT 10;

SELECT
    products.product_category_name AS category,
    SUM(order_items.price) AS total_revenue,
    COUNT(order_items.product_id) AS items_sold

FROM order_items

JOIN products
ON order_items.product_id = products.product_id

GROUP BY products.product_category_name

ORDER BY total_revenue DESC

LIMIT 10;

SELECT
    category_translation.product_category_name_english AS category,

    SUM(order_items.price) AS total_revenue,

    COUNT(order_items.product_id) AS items_sold

FROM order_items

JOIN products
ON order_items.product_id = products.product_id

JOIN category_translation
ON products.product_category_name =
   category_translation.product_category_name

GROUP BY category_translation.product_category_name_english

ORDER BY total_revenue DESC

LIMIT 10;	

SELECT
    customers.customer_state AS state,

    COUNT(orders.order_id) AS total_orders

FROM orders

JOIN customers
ON orders.customer_id = customers.customer_id

GROUP BY customers.customer_state

ORDER BY total_orders DESC

LIMIT 10;

SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    SUM(payment_value) AS total_revenue
FROM order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;


SELECT
    SUM(
        CASE
            WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS late_orders,

    SUM(
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS on_time_or_early_orders

FROM orders

WHERE order_status = 'delivered'

AND order_delivered_customer_date IS NOT NULL

AND order_estimated_delivery_date IS NOT NULL;

SELECT
    sellers.seller_state AS state,

    ROUND(SUM(order_items.price), 2) AS total_revenue,

    COUNT(DISTINCT order_items.order_id) AS total_orders

FROM order_items

JOIN sellers
ON order_items.seller_id = sellers.seller_id

GROUP BY sellers.seller_state

ORDER BY total_revenue DESC

LIMIT 10;

SELECT
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

SELECT
    COUNT(*) AS repeat_customers
FROM
(
    SELECT
        customer_unique_id
    FROM customers
    GROUP BY customer_unique_id
    HAVING COUNT(*) > 1
) AS customer_orders;

SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue,

    COUNT(DISTINCT order_id) AS paid_orders,

    ROUND(
        SUM(payment_value) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value

FROM order_payments;

SELECT
    COUNT(*) AS total_orders,

    SUM(order_id IS NULL) AS missing_order_ids,

    SUM(customer_id IS NULL) AS missing_customer_ids,

    SUM(order_purchase_timestamp IS NULL) AS missing_purchase_dates,

    SUM(order_status IS NULL) AS missing_order_status

FROM orders;