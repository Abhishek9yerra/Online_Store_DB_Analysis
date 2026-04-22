CREATE DATABASE storedb;
USE storedb;

CREATE TABLE Customers (
  customer_id CHAR(10) PRIMARY KEY,   
  full_name VARCHAR(100) NOT NULL,
  city VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE Products (
  product_id CHAR(10) PRIMARY KEY,    
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  price DECIMAL(12,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders Table
CREATE TABLE Orders (
  order_id CHAR(10) PRIMARY KEY,     
  customer_id CHAR(10) NOT NULL,
  order_date DATE NOT NULL,
  status VARCHAR(20) DEFAULT 'PLACED',
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Order Items Table
CREATE TABLE Order_Items (
  order_id CHAR(10) NOT NULL,
  product_id CHAR(10) NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES
('CUSTA9X3K1','Amit','Delhi',NOW()),
('CUSTB7Y8Q2','Priya','Mumbai',NOW()),
('CUSTC4Z5M3','Rahul','Bangalore',NOW()),
('CUSTD2W9L4','Sneha','Hyderabad',NOW()),
('CUSTE6T1N5','Vikram','Chennai',NOW()),
('CUSTF8R7P6','Meera','Pune',NOW()),
('CUSTG3Q2S7','Arjun','Kolkata',NOW()),
('CUSTH5L8K8','Neha','Lucknow',NOW()),
('CUSTI9M4J9','Rohan','Jaipur',NOW()),
('CUSTJ1K6H0','Kavya','Surat',NOW()),
('CUSTK2N7P1','Siddharth','Indore',NOW()),
('CUSTL3M8Q2','Ananya','Nagpur',NOW()),
('CUSTM4O9R3','Manish','Patna',NOW()),
('CUSTN5P0S4','Divya','Bhopal',NOW()),
('CUSTO6Q1T5','Karan','Ahmedabad',NOW()),
('CUSTP7R2U6','Pooja','Coimbatore',NOW()),
('CUSTQ8S3V7','Nikhil','Visakhapatnam',NOW()),
('CUSTR9T4W8','Ritika','Chandigarh',NOW()),
('CUSTS0U5X9','Varun','Noida',NOW()),
('CUSTT1V6Y0','Shreya','Guwahati',NOW()),
('CUSTU2W7Z1','Deepak','Delhi',NOW()),
('CUSTV3X8A2','Alok','Mumbai',NOW()),
('CUSTW4Y9B3','Sunita','Bangalore',NOW()),
('CUSTX5Z0C4','Harish','Hyderabad',NOW()),
('CUSTY6A1D5','Geeta','Chennai',NOW()),
('CUSTZ7B2E6','Santosh','Pune',NOW()),
('CUSTA8C3F7','Jyoti','Kolkata',NOW()),
('CUSTB9D4G8','Ashok','Lucknow',NOW()),
('CUSTC0E5H9','Ramesh','Jaipur',NOW()),
('CUSTD1F6I0','Seema','Surat',NOW()),
('CUSTE2G7J1','Anil','Indore',NOW()),
('CUSTF3H8K2','Kiran','Nagpur',NOW()),
('CUSTG4I9L3','Suresh','Patna',NOW()),
('CUSTH5J0M4','Pinky','Bhopal',NOW()),
('CUSTI6K1N5','Ajay','Ahmedabad',NOW()),
('CUSTJ7L2O6','Rekha','Coimbatore',NOW()),
('CUSTK8M3P7','Tarun','Visakhapatnam',NOW()),
('CUSTL9N4Q8','Maya','Chandigarh',NOW()),
('CUSTM0O5R9','Rajesh','Noida',NOW()),
('CUSTN1P6S0','Anju','Guwahati',NOW()),
('CUSTO2Q7T1','Vivek','Delhi',NOW()),
('CUSTP3R8U2','Snehal','Mumbai',NOW()),
('CUSTQ4S9V3','Dev','Bangalore',NOW()),
('CUSTR5T0W4','Kajal','Hyderabad',NOW()),
('CUSTS6U1X5','Mohit','Chennai',NOW()),
('CUSTT7V2Y6','Lata','Pune',NOW()),
('CUSTU8W3Z7','Gopal','Kolkata',NOW()),
('CUSTV9X4A8','Nisha','Lucknow',NOW()),
('CUSTW0Y5B9','Parth','Jaipur',NOW()),
('CUSTX1Z6C0','Ravi','Surat',NOW());

INSERT INTO Products VALUES
('PRODA1B2C3','Laptop','Electronics',60000,NOW()),
('PRODB4D5E6','Shoes','Fashion',2500,NOW()),
('PRODC7F8G9','Smartphone','Electronics',35000,NOW()),
('PRODD0H1I2','Book','Stationery',400,NOW()),
('PRODE3J4K5','Watch','Accessories',7000,NOW()),
('PRODF6L7M8','Headphones','Electronics',2000,NOW()),
('PRODG9N0O1','Bag','Fashion',3000,NOW()),
('PRODH2P3Q4','Tablet','Electronics',22000,NOW()),
('PRODI5R6S7','Pen','Stationery',50,NOW()),
('PRODJ8T9U0','Sunglasses','Accessories',3500,NOW()),
('PRODK1L2M3','Camera','Electronics',45000,NOW()),
('PRODL4N5O6','T-shirt','Fashion',1200,NOW()),
('PRODM7P8Q9','Notebook','Stationery',150,NOW()),
('PRODN0R1S2','Perfume','Accessories',2500,NOW()),
('PRODO3T4U5','Television','Electronics',40000,NOW()),
('PRODP6V7W8','Jeans','Fashion',2000,NOW()),
('PRODQ9X0Y1','Printer','Electronics',15000,NOW()),
('PRODR2Z3A4','Wallet','Accessories',1800,NOW()),
('PRODS5B6C7','Marker','Stationery',80,NOW()),
('PRODT8D9E0','Earbuds','Electronics',3000,NOW()),
('PRODU1F2G3','Desktop','Electronics',55000,NOW()),
('PRODV4H5I6','Sandals','Fashion',1800,NOW()),
('PRODW7J8K9','Charger','Electronics',1200,NOW()),
('PRODX0L1M2','Diary','Stationery',250,NOW()),
('PRODY3N4O5','Ring','Accessories',5000,NOW()),
('PRODZ6P7Q8','Monitor','Electronics',20000,NOW()),
('PRODA9R0S1','Jacket','Fashion',4000,NOW()),
('PRODB2T3U4','Stapler','Stationery',100,NOW()),
('PRODC5V6W7','Necklace','Accessories',8000,NOW()),
('PRODD8X9Y0','Microwave','Electronics',25000,NOW()),
('PRODE1Z2A3','Shorts','Fashion',1500,NOW()),
('PRODF4B5C6','Glue','Stationery',60,NOW()),
('PRODG7D8E9','Bracelet','Accessories',3500,NOW()),
('PRODH0F1G2','Speaker','Electronics',10000,NOW()),
('PRODI3H4I5','Cap','Fashion',700,NOW()),
('PRODJ6J7K8','Folder','Stationery',120,NOW()),
('PRODK9L0M1','Belt','Accessories',2000,NOW()),
('PRODL2N3O4','Fridge','Electronics',30000,NOW()),
('PRODM5P6Q7','Kurta','Fashion',1800,NOW()),
('PRODN8R9S0','Scissors','Stationery',90,NOW()),
('PRODO1T2U3','Earrings','Accessories',4000,NOW()),
('PRODP4V5W6','Air Conditioner','Electronics',45000,NOW()),
('PRODQ7X8Y9','Suit','Fashion',6000,NOW()),
('PRODR0Z1A2','Highlighter','Stationery',70,NOW()),
('PRODS3B4C5','Chain','Accessories',2500,NOW()),
('PRODT6D7E8','Washing Machine','Electronics',35000,NOW()),
('PRODU9F0G1','Skirt','Fashion',2200,NOW()),
('PRODV2H3I4','Compass','Stationery',150,NOW()),
('PRODW5J6K7','Brooch','Accessories',3000,NOW()),
('PRODX8L9M0','Projector','Electronics',28000,NOW());

INSERT INTO Orders (order_id, customer_id, order_date, status) VALUES
('ORDX1Y2Z3A','CUSTA9X3K1','2026-01-05','PLACED'),
('ORDB4C5D6E','CUSTA9X3K1','2026-02-10','DELIVERED'),
('ORDG7H8I9J','CUSTB7Y8Q2','2026-01-12','PLACED'),
('ORDK0L1M2N','CUSTC4Z5M3','2026-01-20','PLACED'),
('ORDO3P4Q5R','CUSTC4Z5M3','2026-03-15','SHIPPED'),
('ORDS6T7U8V','CUSTD2W9L4','2026-02-02','PLACED'),
('ORDW9X0Y1Z','CUSTE6T1N5','2026-02-15','PLACED'),
('ORDA2B3C4D','CUSTF8R7P6','2026-02-25','DELIVERED'),
('ORDE5F6G7H','CUSTG3Q2S7','2026-03-01','PLACED'),
('ORDI8J9K0L','CUSTH5L8K8','2026-03-10','PLACED'),
('ORDM1N2O3P','CUSTI9M4J9','2026-01-08','DELIVERED'),
('ORDQ4R5S6T','CUSTJ1K6H0','2026-01-18','PLACED'),
('ORDU7V8W9X','CUSTK2N7P1','2026-02-05','SHIPPED'),
('ORDY0Z1A2B','CUSTL3M8Q2','2026-02-14','PLACED'),
('ORDE3F4G5H','CUSTM4O9R3','2026-03-03','DELIVERED'),
('ORDI6J7K8L','CUSTN5P0S4','2026-03-12','PLACED'),
('ORDM9N0O1P','CUSTO6Q1T5','2026-03-20','PLACED'),
('ORDQ2R3S4T','CUSTP7R2U6','2026-04-01','PLACED'),
('ORDU5V6W7X','CUSTQ8S3V7','2026-04-04','DELIVERED'),
('ORDY8Z9A0B','CUSTR9T4W8','2026-04-06','PLACED'),
('ORDC1D2E3F','CUSTS0U5X9','2026-01-22','PLACED'),
('ORDG4H5I6J','CUSTT1V6Y0','2026-01-28','DELIVERED'),
('ORDK7L8M9N','CUSTU2W7Z1','2026-02-08','PLACED'),
('ORDP0Q1R2S','CUSTV3X8A2','2026-02-18','SHIPPED'),
('ORDT3U4V5W','CUSTW4Y9B3','2026-03-06','PLACED'),
('ORDX6Y7Z8A','CUSTX5Z0C4','2026-03-09','PLACED'),
('ORDB9C0D1E','CUSTY6A1D5','2026-03-22','DELIVERED'),
('ORDF2G3H4I','CUSTZ7B2E6','2026-04-02','PLACED'),
('ORDJ5K6L7M','CUSTA8C3F7','2026-04-07','PLACED'),
('ORDN8O9P0Q','CUSTB9D4G8','2026-04-09','PLACED'),
('ORDR1S2T3U','CUSTC0E5H9','2026-04-11','SHIPPED'),
('ORDV4W5X6Y','CUSTD1F6I0','2026-01-03','DELIVERED'),
('ORDZ7A8B9C','CUSTE2G7J1','2026-01-09','PLACED'),
('ORDE0F1G2H','CUSTF3H8K2','2026-01-25','PLACED'),
('ORDI3J4K5L','CUSTG4I9L3','2026-02-01','DELIVERED'),
('ORDM6N7O8P','CUSTH5J0M4','2026-02-12','PLACED'),
('ORDQ9R0S1T','CUSTI6K1N5','2026-02-28','PLACED'),
('ORDU2V3W4X','CUSTJ7L2O6','2026-03-14','SHIPPED'),
('ORDY5Z6A7B','CUSTK8M3P7','2026-03-19','PLACED'),
('ORDC8D9E0F','CUSTL9N4Q8','2026-04-08','PLACED'),
('ORDG1H2I3J','CUSTM0O5R9','2026-04-13','DELIVERED'),
('ORDK4L5M6N','CUSTN1P6S0','2026-04-16','PLACED'),
('ORDP7Q8R9S','CUSTO2Q7T1','2026-04-19','PLACED'),
('ORDT0U1V2W','CUSTP3R8U2','2026-04-21','PLACED'),
('ORDX3Y4Z5A','CUSTQ4S9V3','2026-04-24','PLACED'),
('ORDB6C7D8E','CUSTR5T0W4','2026-04-26','PLACED'),
('ORDG9H0I1J','CUSTS6U1X5','2026-04-27','PLACED');


INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
('ORDX1Y2Z3A','PRODA1B2C3',1),
('ORDX1Y2Z3A','PRODD0H1I2',2),
('ORDB4C5D6E','PRODE3J4K5',1),
('ORDB4C5D6E','PRODF6L7M8',1),
('ORDG7H8I9J','PRODB4D5E6',2),
('ORDK0L1M2N','PRODC7F8G9',1),
('ORDO3P4Q5R','PRODH2P3Q4',1),
('ORDS6T7U8V','PRODF6L7M8',3),
('ORDW9X0Y1Z','PRODG9N0O1',1),
('ORDA2B3C4D','PRODJ8T9U0',2),
('ORDE5F6G7H','PRODI5R6S7',10),
('ORDI8J9K0L','PRODK1L2M3',1),
('ORDM1N2O3P','PRODL4N5O6',1),
('ORDQ4R5S6T','PRODM7P8Q9',2),
('ORDU7V8W9X','PRODN0R1S2',1),
('ORDY0Z1A2B','PRODO3T4U5',1),
('ORDE3F4G5H','PRODP6V7W8',2),
('ORDI6J7K8L','PRODQ9X0Y1',1),
('ORDM9N0O1P','PRODR2Z3A4',1),
('ORDQ2R3S4T','PRODS5B6C7',4),
('ORDU5V6W7X','PRODT8D9E0',1),
('ORDY8Z9A0B','PRODU1F2G3',1),
('ORDC1D2E3F','PRODV4H5I6',2),
('ORDG4H5I6J','PRODW7J8K9',1),
('ORDK7L8M9N','PRODX0L1M2',3),
('ORDP0Q1R2S','PRODY3N4O5',1),
('ORDT3U4V5W','PRODZ6P7Q8',1),
('ORDX6Y7Z8A','PRODA9R0S1',2),
('ORDB9C0D1E','PRODB2T3U4',1),
('ORDF2G3H4I','PRODC5V6W7',1),
('ORDJ5K6L7M','PRODD8X9Y0',2),
('ORDN8O9P0Q','PRODE1Z2A3',1),
('ORDR1S2T3U','PRODF4B5C6',1),
('ORDV4W5X6Y','PRODG7D8E9',2),
('ORDZ7A8B9C','PRODH0F1G2',1),
('ORDE0F1G2H','PRODI3H4I5',1),
('ORDI3J4K5L','PRODJ6J7K8',3),
('ORDM6N7O8P','PRODK9L0M1',1),
('ORDQ9R0S1T','PRODL2N3O4',1),
('ORDU2V3W4X','PRODM5P6Q7',2),
('ORDY5Z6A7B','PRODN8R9S0',1),
('ORDC8D9E0F','PRODO1T2U3',1),
('ORDG1H2I3J','PRODP4V5W6',1),
('ORDK4L5M6N','PRODQ7X8Y9',2),
('ORDP7Q8R9S','PRODR0Z1A2',1),
('ORDT0U1V2W','PRODS3B4C5',1),
('ORDX3Y4Z5A','PRODT6D7E8',1),
('ORDB6C7D8E','PRODU9F0G1',2),
('ORDG9H0I1J','PRODV2H3I4',1),
('ORDG9H0I1J','PRODW5J6K7',1),
('ORDG9H0I1J','PRODX8L9M0',1);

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













