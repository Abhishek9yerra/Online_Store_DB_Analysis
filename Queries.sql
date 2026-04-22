
-- To check the every order is present in orderd items

SELECT o.order_id, COUNT(oi.product_id) AS item_count
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
ORDER BY item_count DESC, o.order_id;


-- Find top-selling products
-- with the quantity
SELECT
  p.product_id,
  p.product_name,
  SUM(oi.quantity) AS total_quantity_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

-- In terms of value of the product
SELECT
  p.product_id,
  p.product_name,
  SUM(oi.quantity * p.price) AS total_revenue
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;
    
-- Identify most valuable customers
-- valueble customers are considerd based on there purchased items products values
SELECT
  c.customer_id,
  c.full_name,
  SUM(oi.quantity * p.price) AS total_spent,
  COUNT(DISTINCT o.order_id) AS orders_count
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;

-- Monthly revenue calculations
SELECT
  DATE_FORMAT(o.order_date, '%Y-%m') AS month,
  SUM(oi.quantity * p.price) AS revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- Category-wise sales analysis
-- here in the taken dataset we are having the following categories
-- Electronics Accessories Fashion Stationary
SELECT
  p.category,
  SUM(oi.quantity) AS units_sold,
  SUM(oi.quantity * p.price) AS revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;
-- Detect inactive customers
-- In my consideration if a person doesnot place an order from past 30 days they are considerd as inactive

SELECT
  c.customer_id,
  c.full_name,
  MAX(o.order_date) AS last_order_date
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING MAX(o.order_date) < DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
   OR MAX(o.order_date) IS NULL;

