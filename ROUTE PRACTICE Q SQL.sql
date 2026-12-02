DROP DATABASE IF EXISTS route_mart;
CREATE DATABASE route_mart;
USE route_mart;
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(40) NOT NULL,
category VARCHAR(20) NOT NULL,
brand VARCHAR(30) NOT NULL,
price DECIMAL(8,2) NOT NULL,
stock INT NOT NULL,
rating DECIMAL(2,1),
launch_year INT
);
CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_name VARCHAR(40) NOT NULL,
city VARCHAR(30) NOT NULL,
category VARCHAR(20) NOT NULL,
quantity INT NOT NULL,
amount DECIMAL(10,2) NOT NULL,
payment_mode ENUM('UPI','Card','Cash','Net Banking') NOT NULL,
order_date DATE NOT NULL,
status ENUM('Delivered','Shipped','Cancelled','Returned') NOT NULL
);
INSERT INTO products VALUES
(1,'Wireless Mouse','Electronics','Logitech',899.00,150,4.3,2022),
(2,'Bluetooth Speaker','Electronics','boAt',2499.00,80,4.1,2021),
(3,'Smart Watch','Electronics','Noise',3999.00,45,3.9,2023),
(4,'USB-C Cable','Electronics','Ambrane',299.00,400,4.0,2020),
(5,'Basmati Rice 5kg','Grocery','India Gate',650.00,200,4.6,2019),
(6,'Olive Oil 1L','Grocery','Figaro',899.00,90,4.2,2021),
(7,'Green Tea Box','Grocery','Tetley',220.00,300,4.4,2020),
(8,'Cotton T-Shirt','Clothing','Allen Solly',799.00,120,4.0,2022),
(9,'Denim Jeans','Clothing','Levis',2499.00,60,4.5,2021),
(10,'Running Shoes','Clothing','Puma',3499.00,35,4.2,2023),
(11,'Winter Jacket','Clothing','Wildcraft',4999.00,20,3.8,2022),
(12,'Non-stick Pan','Home','Prestige',1299.00,70,4.3,2020),
(13,'Table Lamp','Home','Philips',1599.00,55,4.1,2023),
(14,'Bedsheet Set','Home','Bombay Dyeing',1899.00,40,4.4,2022),
(15,'Water Bottle','Home','Milton',449.00,250,4.5,2019),
(16,'Gel Pens Pack','Stationery','Classmate',120.00,500,4.0,2021),
(17,'Notebook A4','Stationery','Camlin',85.00,800,3.9,2020),
(18,'Desk Organizer','Stationery','Solo',549.00,100,4.2,2023),
(19,'Wireless Keyboard','Electronics','Logitech',1799.00,65,4.4,2023),
(20,'Ground Coffee 250g','Grocery','Bru',380.00,180,4.3,2022);
INSERT INTO orders
(customer_name, city, category, quantity, amount, payment_mode, order_date, status) VALUES
('Arun Kumar','Trivandrum','Electronics',1,899,'UPI','2025-01-05','Delivered'),
('Meera Nair','Kochi','Grocery',3,1950,'Card','2025-01-08','Delivered'),
('Rahul Menon','Kochi','Clothing',2,1598,'UPI','2025-01-12','Delivered'),
('Sneha Pillai','Trivandrum','Home',1,1299,'Cash','2025-01-15','Cancelled'),
('Vishnu Prasad','Kozhikode','Electronics',2,4998,'Card','2025-01-20','Delivered'),
('Anjali Das','Bengaluru','Stationery',10,850,'UPI','2025-01-22','Delivered'),
('Farhan Ali','Chennai','Electronics',1,3999,'Net Banking','2025-02-02','Shipped'),
('Divya Raj','Kochi','Clothing',1,2499,'Card','2025-02-05','Returned'),
('Joseph Thomas','Kochi','Home',4,1796,'Cash','2025-02-09','Delivered'),
('Lakshmi Menon','Trivandrum','Grocery',5,1100,'UPI','2025-02-14','Delivered'),
('Kiran Babu','Kozhikode','Clothing',1,4999,'Card','2025-02-18','Delivered'),
('Neha Sharma','Bengaluru','Electronics',3,897,'UPI','2025-02-21','Delivered'),
('Sajith Kumar','Kochi','Stationery',20,1700,'Cash','2025-03-01','Delivered'),
('Reshma Joy','Trivandrum','Home',2,3198,'Net Banking','2025-03-04','Shipped'),
('Anand Krishnan','Chennai','Electronics',1,1799,'UPI','2025-03-08','Delivered'),
('Pooja Varma','Bengaluru','Clothing',3,2397,'Card','2025-03-11','Cancelled'),
('Gokul Raj','Kozhikode','Grocery',2,1300,'Cash','2025-03-15','Delivered'),
('Teena Mathew','Kochi','Electronics',1,2499,'UPI','2025-03-19','Delivered'),
('Imran Khan','Chennai','Clothing',1,3499,'Card','2025-03-22','Delivered'),
('Sreya Nambiar','Trivandrum','Stationery',5,425,'UPI','2025-03-25','Delivered'),
('Arun Kumar','Trivandrum','Home',1,1599,'Card','2025-04-02','Delivered'),
('Rahul Menon','Kochi','Grocery',4,880,'Cash','2025-04-06','Returned'),
('Farhan Ali','Chennai','Home',2,898,'UPI','2025-04-10','Delivered'),
('Meera Nair','Kochi','Electronics',1,3999,'Net Banking','2025-04-14','Delivered'),
('Divya Raj','Kochi','Stationery',8,680,'UPI','2025-04-18','Delivered'),
('Neha Sharma','Bengaluru','Grocery',2,760,'Card','2025-04-22','Shipped'),
('Vishnu Prasad','Kozhikode','Home',1,1899,'UPI','2025-04-25','Delivered'),
('Kiran Babu','Kozhikode','Electronics',2,3598,'Card','2025-05-03','Cancelled'),
('Lakshmi Menon','Trivandrum','Clothing',2,1598,'Cash','2025-05-07','Delivered'),
('Anjali Das','Bengaluru','Electronics',1,2499,'UPI','2025-05-12','Delivered');


--  Displaying records – SELECT
-- Purpose: Retrieve all columns or selected columns from a table.
-- Solved example
-- Display all records from the products table.
SELECT * FROM products;
-- Practice Questions
-- 1. Display all records from the orders table.
-- 2. Display only product name, brand and price from the products table.
-- 3. Display only customer name, city and amount from the orders table.
-- 4. Display product name, category and stock from the products table.


-- 1.
SELECT * FROM orders;

-- 2.
SELECT product_name, brand, price FROM products;

-- 3.
SELECT customer_name, city, amount FROM orders;

-- 4.
SELECT product_name, category, stock FROM products;



 -- Filtering records – WHERE
-- Purpose: Display only records that satisfy a given condition.
-- Solved example
-- Display products that belong to the Electronics category.
SELECT *
FROM products
WHERE category = 'Electronics';
-- Practice Questions
-- 1. Display products that belong to the Grocery category.
-- 2. Find products manufactured by Logitech.
-- 3. Display products with a price greater than ■2,000.
-- 4. Find products with stock less than 100.
-- 5. Display orders placed by customers from Kochi.
-- 6. Find orders where the payment mode is UPI.
-- 7. Display orders with the status Cancelled.
-- 8. Find orders placed after 1st March 2025.
-- 9. Display products with a rating greater than 4.2.
-- 10. Find orders where the quantity is greater than 2.
-- 11. Display products with a price between ■500 and ■2,500.
-- 12. Find orders placed in January 2025.
-- 13. Display orders that are neither Cancelled nor Returned.

-- 1.
SELECT * FROM products
WHERE category = 'Grocery';

-- 2.
SELECT * FROM products
WHERE brand = 'Logitech';

-- 3.
SELECT * FROM products
WHERE price > 2000;

-- 4.
SELECT * FROM products
WHERE stock < 100;

-- 5.
SELECT * FROM orders
WHERE city = 'Kochi';

-- 6.
SELECT * FROM orders
WHERE payment_mode = 'UPI';

-- 7.
SELECT * FROM orders
WHERE status = 'Cancelled';

-- 8.
SELECT * FROM orders
WHERE order_date > '2025-03-01';

-- 9.
SELECT * FROM products
WHERE rating > 4.2;

-- 10.
SELECT * FROM orders
WHERE quantity > 2;

-- 11.
SELECT * FROM products
WHERE price BETWEEN 500 AND 2500;

-- 12.
SELECT * FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-01-31';

-- 13.
SELECT * FROM orders
WHERE status NOT IN ('Cancelled', 'Returned');


-- Sorting records – ORDER BY
-- Purpose: Arrange records in ascending or descending order.
-- Solved example
-- Display products from the lowest price to the highest price.
SELECT *
FROM products
ORDER BY price ASC;
-- Practice Questions
-- 1. Display products from highest price to lowest price.
-- 2. Arrange products alphabetically by product name.
-- 3. Display orders from the oldest to the newest.
-- 4. Arrange orders based on amount, highest first.
-- 5. Display products based on rating, highest first.
-- 6. Arrange customers alphabetically by name.
-- 7. Display products based on stock, lowest first.

-- 1.
SELECT * FROM products
ORDER BY price DESC;

-- 2.
SELECT * FROM products
ORDER BY product_name ASC;

-- 3.
SELECT * FROM orders
ORDER BY order_date ASC;

-- 4.
SELECT * FROM orders
ORDER BY amount DESC;

-- 5.
SELECT * FROM products
ORDER BY rating DESC;

-- 6.
SELECT * FROM orders
ORDER BY customer_name ASC;

-- 7.
SELECT * FROM products
ORDER BY stock ASC;



-- Limiting records – LIMIT
-- Purpose: Display only a specific number of records.
-- Solved example
-- Display the 5 most expensive products.
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;
-- Practice Questions
-- 1. Display the 3 cheapest products.
-- 2. Display the 5 products with the highest stock.
-- 3. Display the latest 5 orders.
-- 4. Display the 3 orders with the highest amount.
-- 5. Display any 5 records from the orders table.
-- 6. Find the 3 products with the lowest ratings.Limiting records – LIMIT


-- 1.
SELECT * FROM products
ORDER BY price ASC
LIMIT 3;

-- 2.
SELECT * FROM products
ORDER BY stock DESC
LIMIT 5;

-- 3.
SELECT * FROM orders
ORDER BY order_date DESC
LIMIT 5;

-- 4.
SELECT * FROM orders
ORDER BY amount DESC
LIMIT 3;

-- 5.
SELECT * FROM orders
LIMIT 5;

-- 6.
SELECT * FROM products
ORDER BY rating ASC
LIMIT 3;




-- Grouping records – GROUP BY
-- Purpose: Group similar records and perform calculations using COUNT(), SUM(), AVG(), MAX() and MIN().
-- Solved example
-- Find the number of products available in each category.
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;
-- Practice Questions
-- 1. Find the number of products available under each brand.
-- 2. Find the average price of products in each category.
-- 3. Calculate the total stock available under each category.
-- 4. Find the highest-priced product in each category.
-- 5. Count the number of orders placed from each city.
-- 6. Find the total order amount for each payment mode.
-- 7. Count the number of orders under each status.
-- 8. Find the total quantity ordered in each category.
-- 9. Find the total amount spent by each customer.
-- 10. Find the average order amount for each city.
-- 11. Count the number of products launched in each year.
-- 12. Find the total quantity ordered by each customer.

-- 1.
SELECT brand, COUNT(*) AS total_products
FROM products
GROUP BY brand;

-- 2.
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

-- 3.
SELECT category, SUM(stock) AS total_stock
FROM products
GROUP BY category;

-- 4.
SELECT category, MAX(price) AS highest_price
FROM products
GROUP BY category;

-- 5.
SELECT city, COUNT(*) AS total_orders
FROM orders
GROUP BY city;

-- 6.
SELECT payment_mode, SUM(amount) AS total_amount
FROM orders
GROUP BY payment_mode;

-- 7.
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 8.
SELECT category, SUM(quantity) AS total_quantity
FROM orders
GROUP BY category;

-- 9.
SELECT customer_name, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_name;

-- 10.
SELECT city, AVG(amount) AS average_amount
FROM orders
GROUP BY city;

-- 11.
SELECT launch_year, COUNT(*) AS total_products
FROM products
GROUP BY launch_year;

-- 12.
SELECT customer_name, SUM(quantity) AS total_quantity
FROM orders
GROUP BY customer_name;




-- Filtering grouped results – HAVING
-- Purpose: Display only groups that satisfy a condition after grouping.
-- Solved example
-- Find cities that have received more than 5 orders.
SELECT city, COUNT(*) AS total_orders
FROM orders
GROUP BY city
HAVING COUNT(*) > 5;
-- Practice Questions
-- 1. Find categories having more than 3 products.
-- 2. Find brands having more than 1 product.
-- 3. Display cities having more than 3 orders.
-- 4. Find payment modes where the total order amount is greater than ■5,000.
-- 5. Display categories where the average product rating is greater than 4.2.
-- 6. Find customers who have placed more than 2 orders.
-- 7. Display cities where the total order amount is greater than ■5,000.
-- 8. Find categories where the total stock is greater than 200.
-- 9. Display customers whose total ordered quantity is greater than 5 

-- 1.
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 3;

-- 2.
SELECT brand, COUNT(*) AS total_products
FROM products
GROUP BY brand
HAVING COUNT(*) > 1;

-- 3.
SELECT city, COUNT(*) AS total_orders
FROM orders
GROUP BY city
HAVING COUNT(*) > 3;

-- 4.
SELECT payment_mode, SUM(amount) AS total_amount
FROM orders
GROUP BY payment_mode
HAVING SUM(amount) > 5000;

-- 5.
SELECT category, AVG(rating) AS average_rating
FROM products
GROUP BY category
HAVING AVG(rating) > 4.2;

-- 6.
SELECT customer_name, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_name
HAVING COUNT(*) > 2;

-- 7.
SELECT city, SUM(amount) AS total_amount
FROM orders
GROUP BY city
HAVING SUM(amount) > 5000;

-- 8.
SELECT category, SUM(stock) AS total_stock
FROM products
GROUP BY category
HAVING SUM(stock) > 200;

-- 9.
SELECT customer_name, SUM(quantity) AS total_quantity
FROM orders
GROUP BY customer_name
HAVING SUM(quantity) > 5;


-- Combining WHERE, GROUP BY and HAVING
-- Purpose: First filter individual records, then group the filtered records, and finally filter the groups.
-- Solved example
-- Find cities having more than 2 Delivered orders.
SELECT city, COUNT(*) AS total_orders
FROM orders
WHERE status = 'Delivered'
GROUP BY city
HAVING COUNT(*) > 2;
-- WHERE – Consider only Delivered orders.
-- GROUP BY – Group the orders city-wise.
-- HAVING – Display cities with more than 2 orders.
-- Practice Questions
-- 1. Find the number of orders placed by each city using only UPI payments.
-- 2. Display cities having more than 2 UPI orders.
-- 3. Find the total order amount for each city, considering only Delivered orders.
-- 4. Display cities where the total amount of Delivered orders is greater than ■3,000.
-- 5. Find the total quantity ordered in each category, considering only Delivered orders.
-- 6. Display categories where the total Delivered quantity is greater than 5.
-- 7. Find the number of orders placed by each customer after 1st March 2025.
-- 8. Display customers who have placed more than 1 order after 1st March 2025.
-- 9. Find the average order amount for each payment mode, considering only Delivered orders.
-- 10. Display payment modes where the average amount of Delivered orders is greater than ■1,000.
-- 11. Find the total quantity ordered by each customer from Kochi.
-- 12. Display customers from Kochi whose total ordered quantity is greater than 3.
-- 13. Find the number of orders for each city, excluding Cancelled orders.
-- 14. Display cities having more than 3 orders, excluding Cancelled orders.
-- 15. Find the total order amount for each category, considering only orders placed during January and February 2025.

-- 1.
SELECT city, COUNT(*) AS total_orders
FROM orders
WHERE payment_mode = 'UPI'
GROUP BY city;

-- 2.
SELECT city, COUNT(*) AS total_orders
FROM orders
WHERE payment_mode = 'UPI'
GROUP BY city
HAVING COUNT(*) > 2;

-- 3.
SELECT city, SUM(amount) AS total_amount
FROM orders
WHERE status = 'Delivered'
GROUP BY city;

-- 4.
SELECT city, SUM(amount) AS total_amount
FROM orders
WHERE status = 'Delivered'
GROUP BY city
HAVING SUM(amount) > 3000;

-- 5.
SELECT category, SUM(quantity) AS total_quantity
FROM orders
WHERE status = 'Delivered'
GROUP BY category;

-- 6.
SELECT category, SUM(quantity) AS total_quantity
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING SUM(quantity) > 5;

-- 7.
SELECT customer_name, COUNT(*) AS total_orders
FROM orders
WHERE order_date > '2025-03-01'
GROUP BY customer_name;

-- 8.
SELECT customer_name, COUNT(*) AS total_orders
FROM orders
WHERE order_date > '2025-03-01'
GROUP BY customer_name
HAVING COUNT(*) > 1;

-- 9.
SELECT payment_mode, AVG(amount) AS average_amount
FROM orders
WHERE status = 'Delivered'
GROUP BY payment_mode;

-- 10.
SELECT payment_mode, AVG(amount) AS average_amount
FROM orders
WHERE status = 'Delivered'
GROUP BY payment_mode
HAVING AVG(amount) > 1000;

-- 11.
SELECT customer_name, SUM(quantity) AS total_quantity
FROM orders
WHERE city = 'Kochi'
GROUP BY customer_name;

-- 12.
SELECT customer_name, SUM(quantity) AS total_quantity
FROM orders
WHERE city = 'Kochi'
GROUP BY customer_name
HAVING SUM(quantity) > 3;

-- 13.
SELECT city, COUNT(*) AS total_orders
FROM orders
WHERE status != 'Cancelled'
GROUP BY city;

-- 14.
SELECT city, COUNT(*) AS total_orders
FROM orders
WHERE status != 'Cancelled'
GROUP BY city
HAVING COUNT(*) > 3;

-- 15.
SELECT category, SUM(amount) AS total_amount
FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-02-28'
GROUP BY category;

-- Mixed Practice – Identify the required clauses
-- Purpose: No hints are given. Read each requirement and decide which SQL clauses are needed.
-- 1. Find the 3 most expensive Electronics products.
-- 2. Display the 5 latest orders placed by customers from Kochi.
-- 3. Find the total quantity ordered by each customer and arrange the results from highest to lowest.
-- 4. Display categories having an average product price greater than ■1,000.
-- 5. Find the top 3 cities based on the number of orders.
-- 6. Display the 3 brands having the highest average product rating.
-- 7. Find the total order amount for each city, but display only cities with an amount above ■5,000.
-- 8. Find the 5 customers who have spent the highest total amount.
-- 9. Display the number of Delivered orders for each city.
-- 10. Find the categories with more than 2 Delivered orders.
-- 11. Display the 3 products with the lowest ratings.
-- 12. Find customers whose total ordered quantity is greater than 5.
-- 13. Display the monthly total order amount, arranged from highest to lowest.
-- 14. Find the city with the highest number of Cancelled orders.
-- 15. Display the top 3 categories based on total quantity ordered.
-- 16. Find the top 3 customers based on their total spending on UPI orders.
-- 17. Display cities having more than 2 orders with an amount greater than ■1,000.
-- 18. Find categories with an average order amount greater than ■2,000, considering only Delivered orders.
-- 19. Display the 3 customers with the highest total spending, excluding Cancelled orders.
-- 20. Find payment modes having more than 2 orders placed in January 2025.

-- 1.
SELECT *
FROM products
WHERE category = 'Electronics'
ORDER BY price DESC
LIMIT 3;

-- 2.
SELECT *
FROM orders
WHERE city = 'Kochi'
ORDER BY order_date DESC
LIMIT 5;

-- 3.
SELECT customer_name, SUM(quantity) AS total_quantity
FROM orders
GROUP BY customer_name
ORDER BY total_quantity DESC;

-- 4.
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 1000;

-- 5.
SELECT city, COUNT(*) AS total_orders
FROM orders
GROUP BY city
ORDER BY total_orders DESC
LIMIT 3;

-- 6.
SELECT brand, AVG(rating) AS average_rating
FROM products
GROUP BY brand
ORDER BY average_rating DESC
LIMIT 3;

-- 7.
SELECT city, SUM(amount) AS total_amount
FROM orders
GROUP BY city
HAVING SUM(amount) > 5000;

-- 8.
SELECT customer_name, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 9.
SELECT city, COUNT(*) AS delivered_orders
FROM orders
WHERE status = 'Delivered'
GROUP BY city;

-- 10.
SELECT category, COUNT(*) AS total_orders
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING COUNT(*) > 2;

-- 11.
SELECT *
FROM products
ORDER BY rating ASC
LIMIT 3;

-- 12.
SELECT customer_name, SUM(quantity) AS total_quantity
FROM orders
GROUP BY customer_name
HAVING SUM(quantity) > 5;

-- 13.
SELECT MONTH(order_date) AS order_month, SUM(amount) AS total_amount
FROM orders
GROUP BY MONTH(order_date)
ORDER BY total_amount DESC;

-- 14.
SELECT city, COUNT(*) AS cancelled_orders
FROM orders
WHERE status = 'Cancelled'
GROUP BY city
ORDER BY cancelled_orders DESC
LIMIT 1;

-- 15.
SELECT category, SUM(quantity) AS total_quantity
FROM orders
GROUP BY category
ORDER BY total_quantity DESC
LIMIT 3;

-- 16.
SELECT customer_name, SUM(amount) AS total_spent
FROM orders
WHERE payment_mode = 'UPI'
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 3;

-- 17.
SELECT city, COUNT(*) AS total_orders
FROM orders
WHERE amount > 1000
GROUP BY city
HAVING COUNT(*) > 2;

-- 18.
SELECT category, AVG(amount) AS average_amount
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING AVG(amount) > 2000;

-- 19.
SELECT customer_name, SUM(amount) AS total_spent
FROM orders
WHERE status != 'Cancelled'
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 3;

-- 20.
SELECT payment_mode, COUNT(*) AS total_orders
FROM orders
WHERE order_date >= '2025-01-01'
  AND order_date < '2025-02-01'
GROUP BY payment_mode
HAVING COUNT(*) > 2;