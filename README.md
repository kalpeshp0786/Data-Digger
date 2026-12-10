# Data-Digger
# E-Commerce Store Database Management System

## Project Overview

The E-Commerce Store Database Management System is a MySQL project designed to manage customers, products, orders, and order details.

This project demonstrates how SQL can be used to store, update, delete, retrieve, and analyze data in an e-commerce database. It uses primary keys, foreign keys, constraints, joins, aggregate functions, subqueries, and date functions to perform different database operations.

## Objectives

- To create and manage an e-commerce database using MySQL.
- To store customer information.
- To manage product prices and stock.
- To maintain customer orders and order details.
- To perform INSERT, SELECT, UPDATE, and DELETE operations.
- To understand primary keys and foreign keys.
- To use SQL constraints for data integrity.
- To retrieve information using filtering and sorting.
- To calculate sales and order statistics using aggregate functions.

## Technologies Used

- MySQL
- MySQL Workbench
- SQL

## Database Name

```sql
ecommerce_store
```

The database is created using:

```sql
CREATE DATABASE IF NOT EXISTS ecommerce_store;
USE ecommerce_store;
```

## Database Tables

This project contains four tables.

### 1. Customers

The `Customers` table stores customer information.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Primary key and auto-increment ID |
| Name | VARCHAR(100) | Customer name |
| Email | VARCHAR(100) | Unique customer email |
| Address | VARCHAR(255) | Customer address |

### 2. Products

The `Products` table stores product information.

| Column | Data Type | Description |
|---|---|---|
| ProductID | INT | Primary key and auto-increment ID |
| ProductName | VARCHAR(100) | Name of the product |
| Price | DECIMAL(10,2) | Product price |
| Stock | INT | Available stock quantity |

### 3. Orders

The `Orders` table stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Primary key and auto-increment ID |
| CustomerID | INT | Foreign key referencing Customers |
| OrderDate | DATE | Date of the order |
| TotalAmount | DECIMAL(10,2) | Total order amount |

### 4. OrderDetails

The `OrderDetails` table stores individual product details for each order.

| Column | Data Type | Description |
|---|---|---|
| OrderDetailID | INT | Primary key and auto-increment ID |
| OrderID | INT | Foreign key referencing Orders |
| ProductID | INT | Foreign key referencing Products |
| Quantity | INT | Quantity ordered |
| SubTotal | DECIMAL(10,2) | Subtotal for the order detail |

## Table Relationships

The database uses foreign keys to connect the tables.

```text
Customers
    |
    | CustomerID
    |
    +-------- Orders
                  |
                  | OrderID
                  |
                  +-------- OrderDetails
                                |
                                | ProductID
                                |
                             Products
```

- One customer can have multiple orders.
- One order can contain multiple order details.
- Each order detail references a product.
- Foreign key constraints help maintain relationships between tables.

## SQL Operations Performed

### 1. Database and Table Creation

- Create the database if it does not already exist.
- Select the database.
- Drop existing project tables before recreating them.
- Create four tables with primary keys, foreign keys, and constraints.

### 2. INSERT Operations

The project inserts sample records into:

- Customers
- Products
- Orders
- OrderDetails

These records are used to test and demonstrate SQL queries.

### 3. SELECT Operations

The project retrieves records from individual tables and displays customer, product, order, and order-detail information.

Examples include:

```sql
SELECT * FROM Customers;

SELECT * FROM Products;

SELECT * FROM Orders;

SELECT * FROM OrderDetails;
```

### 4. UPDATE Operations

The project updates customer addresses, product prices, and order amounts.

Examples:

```sql
UPDATE Customers
SET Address = '99 Salt Lake, Kolkata, West Bengal'
WHERE CustomerID = 3;
```

```sql
UPDATE Products
SET Price = 499.00
WHERE ProductID = 103;
```

```sql
UPDATE Orders
SET TotalAmount = 2599.00
WHERE OrderID = 202;
```

### 5. DELETE Operations

The project demonstrates deleting temporary customer records, temporary orders, and products with zero stock.

Example:

```sql
DELETE FROM Products
WHERE Stock = 0;
```

### 6. Filtering and Sorting

The project uses `WHERE`, `BETWEEN`, and `ORDER BY` to filter and sort records.

Examples:

- Find products within a specified price range.
- Display products in descending order of price.
- Find orders placed during the last 30 days.
- Retrieve customer records by name.

### 7. Aggregate Functions

The project uses aggregate functions to analyze data.

| Function | Purpose |
|---|---|
| `COUNT()` | Counts records |
| `SUM()` | Calculates the total |
| `AVG()` | Calculates the average |
| `MAX()` | Finds the maximum value |
| `MIN()` | Finds the minimum value |

Examples include calculating total revenue, highest and lowest product prices, average order amount, and the number of times a product appears in order details.

### 8. Subqueries

The project uses subqueries to find the most expensive and cheapest products.

Example:

```sql
SELECT *
FROM Products
WHERE Price = (
    SELECT MAX(Price)
    FROM Products
);
```

### 9. JOIN and GROUP BY

The project joins `OrderDetails` with `Products` to analyze product sales.

Example:

```sql
SELECT p.ProductName,
       SUM(od.Quantity) AS Total_Quantity_Ordered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Quantity_Ordered DESC
LIMIT 3;
```

This query displays the three products with the highest total quantities ordered among the remaining product records.

## SQL Constraints Used

### Primary Key

Uniquely identifies each record in a table.

### Foreign Key

Connects related tables and maintains referential integrity.

### NOT NULL

Ensures that required columns contain values.

### UNIQUE

Prevents duplicate email addresses in the Customers table.

### CHECK

Restricts values according to specified conditions, such as non-negative prices and positive order quantities.

### DEFAULT

Sets the default stock quantity to `0` when no stock value is supplied.

### ON UPDATE CASCADE

Updates related foreign key values when the referenced key changes.

### ON DELETE RESTRICT

Prevents deletion of referenced customer or product records when dependent records exist.

### ON DELETE CASCADE

Automatically deletes associated order details when their referenced order is deleted.

## Project Structure

```text
E-Commerce-Store/
|
├── ecommerce_store.sql
└── README.md
```

Save your SQL script as `ecommerce_store.sql`, or use your existing SQL filename.

## How to Run the Project

### Step 1: Install MySQL

Install MySQL Server and MySQL Workbench, if they are not already installed.

### Step 2: Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### Step 3: Open the SQL File

Open your saved SQL script in the SQL Editor.

### Step 4: Execute the Script

Execute the script to create the database, create the tables, insert sample data, and run the queries.

The script uses `DROP TABLE IF EXISTS`, so running it again will remove and recreate the four project tables and their sample data. Do not run it against important existing data.

### Step 5: View the Results

Execute the queries and check the result grids in MySQL Workbench to see the retrieved and analyzed data.

## Learning Outcomes

Through this project, I learned:

- How to create a database and tables in MySQL.
- How to insert, update, delete, and retrieve records.
- How primary keys and foreign keys work.
- How to apply SQL constraints.
- How to use filtering and sorting operations.
- How to use aggregate functions.
- How to write subqueries.
- How to join multiple tables.
- How to group and analyze product sales.
- How to use date functions for order analysis.
- How to maintain relationships between database tables.

## Conclusion

The E-Commerce Store Database Management System demonstrates the practical use of MySQL in managing e-commerce data.

It covers database creation, table relationships, data manipulation, constraints, joins, subqueries, aggregate functions, and sales analysis. This project provides a foundation for understanding relational database management and writing SQL queries for real-world applications.

## Author

Meet Prajapati
