-- Task 4

-- 1. Count total number of products
SELECT COUNT(*) AS total_products
FROM Products;

-- 2. Find average product price
SELECT AVG(price) AS avg_price
FROM Products;

-- 3. Total stock value by category
SELECT c.CategoryName, 
       SUM(p.Price * IFNULL(p.Stock, 0)) AS total_stock_value
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName;

-- 4. Number of orders placed by each user
SELECT u.Name AS customer_name, COUNT(o.OrderID) AS total_orders
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
GROUP BY u.Name;

-- 5. Highest order amount by each customer
SELECT u.Name AS customer_name, MAX(o.TotalAmount) AS highest_order_amount
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
GROUP BY u.Name;

-- 6. Average order amount for customers with more than 1 order
SELECT u.Name AS customer_name, AVG(o.TotalAmount) AS avg_order_amount
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
GROUP BY u.Name
HAVING COUNT(o.OrderID) > 1;

-- 7. Total sales per product
SELECT p.Name AS product_name, SUM(oi.Quantity * oi.Price) AS total_sales
FROM OrderItems oi
JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.Name;

-- 8. Round average price to 2 decimal places
SELECT ROUND(AVG(price), 2) AS avg_price_rounded
FROM Products;

-- 9. Minimum and maximum product price
SELECT MIN(price) AS min_price, MAX(price) AS max_price
FROM Products;

-- 10. Categories with more than 1 product
SELECT c.CategoryName, COUNT(p.ProductID) AS product_count
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
HAVING COUNT(p.ProductID) > 1;
