---create Database 
CREATE DATABASE EcommerceDB;

---Use database 
use EcommerceDB;

---1. Categories Table
CREATE TABLE Categories(
category_id INT PRIMARY KEY AUTO_INCREMENT,
category_name VARCHAR(50) NOT NULL
);

---2. Product Table
CREATE TABLE Products(
product_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
category_id INT,
price DECIMAL(10,2),
stock_quantity INT,
added_date DATE,
FOREIGN KEY(category_id) REFERENCES Categories(category_id));

---3. Customers Table
CREATE TABLE Customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
email VARCHAR(100),
phone_number VARCHAR(15),
address VARCHAR(200),
registration_date DATE);

---4. Orders Table
CREATE TABLE Orders(
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
order_date DATE,
total_amount DECIMAL(10,2),
status ENUM('Pending', 'Shiped', 'Delivered', 'Cancelled'),
FOREIGN KEY(customer_id)
REFERENCES Customers(customer_id));

---5. Order_Items Table
CREATE TABLE Order_Items(
order_item_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
product_id INT,
quantity INT,
subtotal DECIMAL(10,2),

FOREIGN KEY(order_id)
REFERENCES Orders(order_id), 

FOREIGN KEY(product_id)
REFERENCES Products(product_id)
);

---6.Payments Table
CREATE TABLE Payments(
payment_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
payment_date DATE,
payment_method ENUM('Credit Card', 'PayPal', 'UPI'),
payment_status ENUM('Paid', 'Pending', 'Failed'),

FOREIGN KEY(order_id)
REFERENCES Orders(order_id)
);

---7. Shipping Table
CREATE TABLE Shipping(
shipping_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
shipping_date DATE,
delivery_date DATE,
shipping_status ENUM('Dispatched','In Transit','Delivered'),

FOREIGN KEY(order_id)
REFERENCES Orders(order_id)
);

--Insert Categories
INSERT INTO Categories (category_name) VALUES
("Electronics"), ("Fashion"), ("Home Appliances"), ("Books"), ("Accessories");

--insert Products
INSERT INTO Products (name, category_id, price, stock_quantity, added_date) VALUES
("Laptop", 1, 60000, 1000,  "2026-01-10"),
("Smartphone", 1, 20000, 1000,  "2026-02-15"),
("T-Shirt", 2, 500, 1000,  "2026-03-05"),
("Washing Machine", 3, 25000, 1000,  "2026-01-20"),
("Python Book", 4, 800, 1000,  "2026-04-10"),
("Headphone", 5, 1500, 1000,  "2026-05-12");

--insert Customers
INSERT INTO Customers (name, email, phone_number, address, registration_date) VALUES
("Krupa", "krupa@gmail.com", "9875415789", "Surat", "2021-05-10"),
("Kaushal", "kaushal@gmail.com", "9875482365", "Ahemadabad", "2023-03-15"),
("Avni", "avni@gmail.com", "98784587210", "Surat", "2024-06-20"),
("Priti", NULL, "9999787845", "Mumbai", "2022-08-10"),
("Bela", "bela@gmail.com", "9745321578", "Vadodra", "2025-01-05");

--insert Orders
INSERT INTO Orders(customer_id, order_date, total_amount, status) VALUES
(1, "2026-01-15", 120000, "Delivered"),
(1, "2026-02-20", 25000, "Delivered"),
(2, "2026-03-10", 60000, "Shipped"),
(2, "2026-04-12", 20000, "Pending"),
(3, "2026-05-15", 1500, "Delivered"),
(3, "2026-06-20", 800, "Delivered"),
(4, "2026-07-10", 25000, "Cancelled"),
(4, "2026-08-15", 60000, "DElivered"),
(5, "2026-10-01", 20000, "Pending"),
(1, "2026-11-15", 60000, "Delivered");

SHOW CREATE TABLE Orders;

ALTER TABLE Orders 
MODIFY status ENUM("Pending", "Shipped", "Delivered", "Cancelled");

--insert order_items
INSERT INTO Order_Items (order_id, product_id, quantity, subtotal) VALUES 
(11,7,2,120000),
(12,10,1,25000),
(13,7,1,60000),
(14,8,1,20000),
(15,12,1,1500),
(16,11,1,800),
(17,10,1,25000),
(18,7,1,60000),
(19,8,1,20000),
(20,7,1,60000);

SELECT * FROM Orders;

SELECT * FROM Products;

SELECT order_id, customer_id, total_amount
FROM Orders;

 SELECT * FROM Order_Items;
 
 --insert payemnts
 INSERT INTO Payments (order_id, payment_date, payment_method, payment_status) VALUES
 (11, "2026-01-15", "UPI", "Paid"),
 (12, "2026-02-20", "Credit Card", "Paid"),
 (13, "2026-03-10", "PayPal", "Paid"),
 (14, "2026-04-12", "UPI", "Paid"),
 (15, "2026-05-15", "UPI", "Paid"),
 (16, "2026-06-20", "Credit Card", "Paid"),
 (17, "2026-07-10", "UPI", "Failed"),
 (18, "2026-08-15", "PayPal", "Paid"),
 (19, "2026-10-01", "UPI", "Pending"),
 (20, "2026-11-15", "Credit Card", "Paid");
 
 --insert shipping
 INSERT INTO Shipping (order_id, shipping_date, delivery_date, shipping_status) VALUES
 (11, "2026-01-16", "2026-01-20", "Delivered"),
 (12, "2026-02-21", "2026-02-25", "Delivered"),
 (13, "2026-03-16", NULL, "In Transit"),
 (15, "2026-05-16", "2026-05-19", "Delivered"),
 (16, "2026-06-21", "2026-06-23", "Delivered"),
 (18, "2026-08-16", "2026-08-20", "Delivered"),
 (20, "2026-11-16", "2026-11-19", "Delivered");
 
 --CRUD OPERATIONS
 --INSERT NEW PRODUCT
 INSERT INTO Products(name, category_id, price, stock_quantity, added_date) VALUES 
 ("Smart Watch", 5, 3000, 50, CURDATE());
 
 ---INSERT A NEW CUSTOMER
 INSERT INTO Customers (name, email, phone_number, address, registration_date) VALUES
 ("Neha", "neha@gmail.com", "9875482563", "Surat", CURDATE());
 
 --INSERT A NEW ORDER
 INSERT INTO Orders (customer_id, order_date, total_amount, status) VALUES
 (5, CURDATE(), 3000, "Pending")
 
 --update product stock when an order is placed
 UPDATE Products SET stock_quantity = stock_quantity-2
 WHERE product_id = 7;
 
 --delete cancelled orders older than 30 days
 DELETE FROM Payments 
 WHERE order_id IN (
  SELECT order_id FROM Orders
  WHERE status = "Cancelled"
  AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY));
  
--DELETE RELATED SHIPPING RECORDS
DELETE FROM Shipping 
WHERE order_id IN(
SELECT order_id FROM Orders
WHERE status="Cancelled"
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY));
  

SELECT * FROM Orders WHERE status="Cancelled" AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);

--DELETE RELATED RECORDS FROM ORDER_ITEMS
DELETE FROM Order_items WHERE order_id IN (
SELECT order_id FROM Orders
WHERE status="Cancelled"
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);

---DELETE RELATED RECORDS FROM PAYMENTS
DELETE FROM Payments 
WHERE order_id IN(
SELECT order_id FROM Orders 
WHERE status = "Cancelled"
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY));

---delete related records from shipping
DELETE FROM Shipping 
WHERE order_id IN(
SELECT order_id
FROM Orders
WHERE status = "Cancelled"
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY));

----DELETE CANCELLED ORDERS
DELETE FROM Orders 
WHERE status = "Cancelled"
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);

--SQL CLAUSES(WHERE, HAVING, LIMIT)
--FIND ALL ORDERS PLACED IN THE LAST 6 MONTHS
SELECT * FROM Orders 
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

--GET THE 5 HIGHEST-PRICED PRODUCTS
SELECT * FROM Products ORDER BY price DESC LIMIT 5;

--find customers who have placed more than 3 orders
SELECT customer_id, COUNT(order_id) AS total_orders FROM  Orders
GROUP BY customer_id
HAVING COUNT(order_id) > 3;

--sql operators (and or not)
--orders with pending status and paid payemnt status 

SELECT Orders.order_id, Orders.status, Payments.payment_status FROM Orders
INNER JOIN Payments 
ON Orders.order_id=Payments.order_id
WHERE Orders.status = "Pending"
AND Payments.payment_status="Paid";

--products that are not out of stock
SELECT * FROM Products WHERE NOT stock_quantity = 0;

--customers registered after 2022 or who have made purchases above 10,000
SELECT * FROM Customers
WHERE registration_date > "2022-12-31"
OR customer_id IN(
SELECT customer_id
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 10000

---SORTING AND GROUPING(ORDER BY, GROUP BY)

--list all products sorted by price in descening orer
SELECT * FROM  Products ORDER BY price DESC;

--display the number of orders placed by each customer
SELECT Customers.customer_id, Customers.name, 
COUNT(Orders.order_id) AS total_orders
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.name;

--total revenue generated per category
SELECT Categories.category_name, SUM(Order_Items.subtotal) AS total_revenue
FROM Categories
INNER JOIN Products
ON Categories.category_id = Products.category_id
INNER JOIN Order_items
ON Products.product_id = Order_items.product_id
INNER JOIN Orders
ON Order_items.order_id = Orders.order_id
WHERE Orders.status != "cancelled"
GROUP BY  Categories.category_id, Categories.category_name;

---aggregation functions

--find total revenue genrated by the store
SELECT SUM(total_amount) AS total_revenue FROM Orders
WHERE status != "Cancelled";

--identify the most purchased product
SELECT Products.product_id, Products.name, SUM(Order_items.quantity)  AS total_sold
FROM Products
INNER JOIN Order_items
ON Products.product_id = Order_items.product_id
INNER JOIN Orders
ON Order_items.order_id = Orders.order_id
WHERE Orders.status != "Cancelled"
GROUP BY Products.product_id, Products.name
ORDER BY total_sold DESC
LIMIT 1;

--calculate average order value
SELECT AVG(total_amount) AS average_order_value
FROM Orders
WHERE status != "Cancelled";

--find maximum and minimum product prices
SELECT MAX(price) AS  highest_price,
MIN(price) AS lowest_price
FROM Products;

--count total customer
SELECT COUNT(*) AS total_customers FROM  Customers;

--implemeting joins
--retriving products along with category names using Inner join

SELECT Products.product_id, Products.name, Categories.category_name
FROM Products 
INNER JOIN Categories
ON Products.category_id=Categories.category_id;

--get all order with customer details using left join.
SELECT Orders.order_id, Customers.name, Orders.order_date, 
Orders.total_amount, Orders.status
FROM Customers
LEFT JOIN  Orders
ON Customers.customer_id = Orders.customer_id;

--find orders that havent been shipped using RIGHT JOIN
SELECT Orders.order_id, Orders.status,
Shipping.Shipping_status
FROM Shipping 
RIGHT JOIN Orders
ON Shipping.order_id = Orders.order_id
WHERE Shipping.shipping_id IS NULL;

--CUTSOMERS WHO HAVENT NEVER PLACED AN ORDER USING FULL OUTER JOIN 

SELECT Customers.customer_id,
Customers.name,
Orders.order_id
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL 
UNION
SELECT Customers.customer_id,
Customers.name, Orders.order_id
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Customers.customer_id IS NULL;

--subqueries
SELECT * FROM Orders
WHERE customer_id IN(SELECT customer_id FROM Customers
WHERE registration_date > "2022-12-31");

--identify the customer who has spent the most
SELECT Customer_id, name FROM Customers
WHERE customer_id =(
SELECT customer_id
FROM Orders
WHERE status != "Cancelled"
GROUP BY customer_id
ORDER BY SUM(total_amount) DESC
LIMIT 1 );

--get products that have never been ordered
SELECT * FROM Products
WHERE product_id NOT IN(
SELECT product_id
FROM Order_items);

--Date and time functions

--EXTRACT THE MONTH FROM ORDER_DATE TO COUNT ORDERS PER MONTH.
SELECT MONTH(order_date) AS order_month,
COUNT(order_id) AS total_orders
FROM Orders
GROUP BY MONTH(order_date)
ORDER BY order_month;

--CALCULATE DELIVERY TIME USING SHIPPING_DATE AND DELIVERY_DATE
SELECT shipping_id, order_id, shipping_date, delivery_date, DATEDIFF(delivery_date, shipping_date)
AS delivery_days
FROM Shipping WHERE delivery_date IS NOT NULL;

--FORMAT ORDER DATE AS DD-MM-YYYY
SELECT  order_id, DATE_FORMAT(order_date, "%d-%m-%Y")
AS formatted_order_date
FROM Orders;

--STRING MANIPULATION FUNCTIONS\

--CONVERT ALL PRODUCTS NAMES TO UPPRECASE
UPDATE Products
SET name=UPPER(name);

SELECT UPPER(name) AS uppercase_product_name FROM Products; 

--trim whitespace from sutomers names
UPDATE Customers
SET name=TRIM(name);

--replace missing email values with "Not Provided"

UPDATE Customers 
SET email = "Not Provided"
WHERE email IS NULL OR TRIM(email) = "";

---Windows functions

--rank customers based on total spending
SELECT customer_id,
 name, 
 total_spending, 
 RANK() OVER (ORDER BY total_spending DESC)
AS  customer_rank
FROM (SELECT Customers.customer_id, Customers.name, 
COALESCE(SUM(CASE
WHEN Orders.status != "Cancelled"
THEN Orders.total_amount
ELSE 0
END),0) AS total_spending 
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.name) AS  CustomerSpending;

--show cumulative total revenue per month
SELECT order_month, monthly_revenue, SUM(monthly_revenue) OVER
(ORDER BY order_month) AS cumulative_revenue
FROM( SELECT
DATE_FORMAT(order_date, "%Y-%m") AS  order_month,
SUM(total_amount) AS monthly_revenue
FROM Orders WHERE status != "cancelled"
GROUP BY DATE_FORMAT(order_date, "%Y-%m")) AS MonthlySales
ORDER BY order_month;

--display running  total of orders placed 
SELECT order_id, order_date, COUNT(*) OVER(
ORDER BY order_date, order_id
ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW) AS running_total_orders
FROM Orders;

--CASE expression
--assign loyalty status
SELECT customer_id, name, total_spending, CASE 
WHEN total_spending > 50000
THEN "Gold"
WHEN total_spending >= 20000
THEN "Silver"
ELSE "Bronze"
END AS  Loyalty_status
FROM (SELECT Customers.customer_id,
Customers.name, COALESCE(SUM(CASE 
WHEN Orders.status != "Cancelled"
THEN Orders.total_amount
ELSE 0
END
),0) AS  total_spending
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.name
) AS CustomerSpending;

--categories products based on units sold
SELECT product_id, name, total_sold,
CASE
WHEN total_sold > 500
THEN "Best Seller"
WHEN total_sold >=200
THEN "popular"
ELSE "Regular"
END AS Product_Category
FROM (SELECT Products.product_id,
Products.name,
COALESCE(SUM(CASE
WHEN Orders.status != "Cancelled"
THEN Order_items.quantity
ELSE 0
END 
),0) AS total_sold
FROM Products
LEFT JOIN  Order_items
ON Products.product_id = Order_items.product_id
LEFT JOIN Orders
ON Order_items.order_id=Orders.order_id
GROUP BY Products.product_id, Products.name) AS ProductSales;













































 
 
 
 
 





















