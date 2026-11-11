SELECT
    p.title,
    c.name AS category,
    s.store_name AS seller
FROM products p
JOIN categories c ON p.category_id = c.id
JOIN sellers s ON p.seller_id = s.id;


SELECT
    p.title
FROM products p
LEFT JOIN reviews r ON p.id = r.product_id
WHERE r.id IS NULL;


SELECT
    c.name AS category,
    COUNT(p.id) AS products_count,
    AVG(p.price) AS avg_price
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.name;


SELECT
    s.store_name,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM sellers s
JOIN products p ON p.seller_id = s.id
JOIN order_items oi ON oi.product_id = p.id
GROUP BY s.store_name
HAVING SUM(oi.quantity * oi.unit_price) > 7000000;




SELECT title, price
FROM products
WHERE price < (
    SELECT AVG(price)
    FROM products
);


SELECT title
FROM products
WHERE category_id IN (
    SELECT id
    FROM categories
    WHERE name ILIKE '%а%'
);


SELECT u.name
FROM users u
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.user_id = u.id
);




WITH category_counts AS (
    SELECT
        category_id,
        COUNT(*) AS products_count
    FROM products
    GROUP BY category_id
)
SELECT
    c.name,
    cc.products_count
FROM category_counts cc
JOIN categories c ON c.id = cc.category_id;


WITH RECURSIVE category_tree AS (
    SELECT id, name, parent_id, 1 AS level
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    SELECT c.id, c.name, c.parent_id, ct.level + 1
    FROM categories c
    JOIN category_tree ct ON c.parent_id = ct.id
)
SELECT *
FROM category_tree
ORDER BY level, id;




CREATE OR REPLACE VIEW user_order_stats AS
SELECT
    u.id AS user_id,
    u.name AS user_name,
    COUNT(o.id) AS orders_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.name;


CREATE OR REPLACE VIEW product_stock_stats AS
SELECT
    p.title,
    COALESCE(st.quantity, 0) AS stock_quantity
FROM products p
LEFT JOIN stock st ON p.id = st.product_id;


SELECT *
FROM user_order_stats;


SELECT *
FROM product_stock_stats;