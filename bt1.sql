
DROP DATABASE IF EXISTS orders_management;
CREATE DATABASE orders_management;
USE orders_management;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    total_amount DECIMAL(15, 2),
    status VARCHAR(20),
    note VARCHAR(255),
    user_id INT NULL
);
SELECT *,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm' 
        ELSE 'Bình thường' 
    END AS Alert_Level
FROM orders
WHERE 
    total_amount BETWEEN 2000000 AND 5000000 
    AND status != 'CANCELLED'
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;