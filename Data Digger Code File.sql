CREATE DATABASE IF NOT EXISTS ecommerce_store;

USE ecommerce_store;

DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;


CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name       VARCHAR(100) NOT NULL,
    Email      VARCHAR(100) NOT NULL UNIQUE,
    Address    VARCHAR(255)
);


CREATE TABLE Orders (
    OrderID     INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID  INT NOT NULL,
    OrderDate   DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL CHECK (TotalAmount >= 0),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Products (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price       DECIMAL(10, 2) NOT NULL CHECK (Price >= 0),
    Stock       INT NOT NULL DEFAULT 0 CHECK (Stock >= 0)
);


CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID       INT NOT NULL,
    ProductID     INT NOT NULL,
    Quantity      INT NOT NULL CHECK (Quantity > 0),
    SubTotal      DECIMAL(10, 2) NOT NULL CHECK (SubTotal >= 0),
    CONSTRAINT fk_details_order
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_details_product
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
    (1, 'Alice',  'alice.sharma@example.com', '12 MG Road, Bengaluru, Karnataka'),
    (2, 'Bob',    'bob.patel@example.com',    '45 Linking Road, Mumbai, Maharashtra'),
    (3, 'Carol',  'carol.mehta@example.com',  '8 Park Street, Kolkata, West Bengal'),
    (4, 'David',  'david.singh@example.com',  '221 Civil Lines, Jaipur, Rajasthan'),
    (5, 'Eve',    'eve.kapoor@example.com',   'Sector 62, Noida, Uttar Pradesh');

SELECT * FROM Customers;


UPDATE Customers
SET Address = '99 Salt Lake, Kolkata, West Bengal'
WHERE CustomerID = 3;

SELECT * FROM Customers WHERE CustomerID = 3;


SELECT * FROM Customers
WHERE Name = 'Alice';


INSERT INTO Customers (CustomerID, Name, Email, Address) VALUES
    (99, 'Temp User', 'temp.user@example.com', 'Temporary Address');

DELETE FROM Customers
WHERE CustomerID = 99;


SELECT * FROM Customers;


INSERT INTO Products (ProductID, ProductName, Price, Stock) VALUES
    (101, 'Wireless Mouse',      799.00,  50),
    (102, 'Mechanical Keyboard', 2499.00, 30),
    (103, 'USB-C Cable',         450.00, 100),
    (104, 'Laptop Stand',        1499.00,   0),
    (105, 'Bluetooth Headphones',1999.00,  25),
    (106, 'Monitor Light Bar',   999.00,   15);


SELECT * FROM Products
ORDER BY Price DESC;


UPDATE Products
SET Price = 499.00
WHERE ProductID = 103;


SELECT * FROM Products WHERE ProductID = 103;


SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;


SELECT MAX(Price) AS Most_Expensive_Price,
       MIN(Price) AS Cheapest_Price
FROM Products;


SELECT * FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products);


SELECT * FROM Products
WHERE Price = (SELECT MIN(Price) FROM Products);


DELETE FROM Products
WHERE Stock = 0;


SELECT * FROM Products ORDER BY ProductID;


INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
    (201, 1, DATE_SUB(CURDATE(), INTERVAL 2  DAY), 2048.00),
    (202, 1, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 2499.00),
    (203, 2, DATE_SUB(CURDATE(), INTERVAL 5  DAY), 2798.00),
    (204, 3, DATE_SUB(CURDATE(), INTERVAL 45 DAY), 1998.00),
    (205, 4, DATE_SUB(CURDATE(), INTERVAL 1  DAY), 3998.00),
    (206, 5, DATE_SUB(CURDATE(), INTERVAL 15 DAY),  999.00);


SELECT * FROM Orders
WHERE CustomerID = 1;


UPDATE Orders
SET TotalAmount = 2599.00
WHERE OrderID = 202;


SELECT * FROM Orders WHERE OrderID = 202;


SELECT MAX(TotalAmount) AS Highest_Order_Amount,
       MIN(TotalAmount) AS Lowest_Order_Amount,
       AVG(TotalAmount) AS Average_Order_Amount
FROM Orders;


SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY OrderDate DESC;


INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
    (299, 1, CURDATE(), 100.00);

DELETE FROM Orders
WHERE OrderID = 299;


SELECT * FROM Orders ORDER BY OrderID;


INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal) VALUES
    (301, 201, 101, 2, 1598.00),
    (302, 201, 103, 1,  450.00),
    (303, 202, 102, 1, 2499.00),
    (304, 203, 105, 1, 1999.00),
    (305, 203, 101, 1,  799.00),
    (306, 204, 106, 2, 1998.00),
    (307, 205, 105, 2, 3998.00),
    (308, 206, 106, 1,  999.00);


SELECT * FROM OrderDetails
WHERE OrderID = 201;


SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT p.ProductName,
       SUM(od.Quantity) AS Total_Quantity_Ordered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Quantity_Ordered DESC
LIMIT 3;


SELECT COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 105;


SELECT p.ProductName, COUNT(*) AS Times_Sold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
WHERE od.ProductID = 105
GROUP BY p.ProductName;


SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
