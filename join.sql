-- 5.1 

SELECT p.product_name, b.brand_name
FROM production.products AS p
JOIN production.brands AS b
    ON p.brand_id = b.brand_id;


-- 5.2 

SELECT s.store_id, s.store_name
FROM sales.stores AS s
LEFT JOIN sales.staffs AS st
    ON s.store_id = st.store_id
WHERE st.staff_id IS NULL;



-- 5.3 

SELECT p.product_name, s.quantity
FROM production.products AS p
JOIN production.stocks AS s
    ON p.product_id = s.product_id
WHERE s.store_id = 1
    AND s.quantity < 5;





-- 5.4  

SELECT
    m.staff_id   AS manager_id,
    m.first_name || ' ' || m.last_name AS manager_name,
    e.staff_id   AS employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    1 AS placeholder_count
FROM sales.staffs AS e
JOIN sales.staffs AS m
    ON e.manager_id = m.staff_id;



    -- 5.5 

    SELECT
    o.order_id,
    p.product_name,
    oi.quantity
FROM sales.orders AS o
JOIN sales.order_items AS oi
    ON o.order_id = oi.order_id
JOIN production.products AS p
    ON oi.product_id = p.product_id
WHERE o.order_id = 1;



--5.6

SELECT COUNT(*)
FROM sales.orders
WHERE order_date >= '2024-01-01' AND order_date < '2025-01-01';

--5.7

SELECT st.store_id, p.product_id, p.product_name
FROM sales.stores AS st
CROSS JOIN production.products AS p
LEFT JOIN production.stocks AS s
    ON s.store_id = st.store_id AND s.product_id = p.product_id
WHERE s.quantity IS NULL;