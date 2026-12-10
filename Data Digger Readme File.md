# E-Commerce Store Database Management System

## About the Project

The E-Commerce Store Database Management System is a MySQL-based project developed to manage the basic data of an online shopping store.

This project stores and manages customer information, product details, customer orders, and order details. It demonstrates how SQL queries can be used to insert, retrieve, update, delete, and analyze data in a relational database.

The project also uses primary keys, foreign keys, constraints, joins, subqueries, aggregate functions, and date functions to perform different database operations.

## Project Objectives

- To create and manage an e-commerce database using MySQL.
- To store customer details and product information.
- To manage orders and their associated product details.
- To perform CRUD operations using SQL.
- To maintain relationships between database tables.
- To apply constraints for data accuracy and integrity.
- To analyze product prices, order amounts, and sales quantities.
- To practice SQL queries using real-world e-commerce examples.

## Technologies Used

- **Database:** MySQL
- **Database Tool:** MySQL Workbench
- **Language:** SQL

## Database Information

**Database Name:** `ecommerce_store`

The database contains four tables:

1. `Customers`
2. `Products`
3. `Orders`
4. `OrderDetails`

## Database Schema

### 1. Customers

Stores the information of customers.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Primary key, auto-increment |
| Name | VARCHAR(100) | Customer name |
| Email | VARCHAR(100) | Unique email address |
| Address | VARCHAR(255) | Customer address |

### 2. Products

Stores the products available in the store.

| Column | Data Type | Description |
|---|---|---|
| ProductID | INT | Primary key, auto-increment |
| ProductName | VARCHAR(100) | Product name |
| Price | DECIMAL(10,2) | Product price |
| Stock | INT | Available stock quantity |

### 3. Orders

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Primary key, auto-increment |
| CustomerID | INT | Foreign key referencing Customers |
| OrderDate | DATE | Date of the order |
| TotalAmount | DECIMAL(10,2) | Total order amount |

### 4. OrderDetails

Stores the products and quantities associated with each order.

| Column | Data Type | Description |
|---|---|---|
| OrderDetailID | INT | Primary key, auto-increment |
| OrderID | INT | Foreign key referencing Orders |
| ProductID | INT | Foreign key referencing Products |
| Quantity | INT | Quantity ordered |
| SubTotal | DECIMAL(10,2) | Subtotal amount |

## Entity Relationship

The tables are connected through primary keys and foreign keys.

```text
Customers
    |
    | CustomerID
    |
    | One-to-Many
    |
  Orders
    |
    | OrderID
    |
    | One-to-Many
    |
OrderDetails
    |
    | ProductID
    |
    | Many-to-One
    |
 Products
```

**Relationships:**

- One customer can place multiple orders.
- One order can contain multiple order-detail records.
- Each order-detail record references a product.
- A product can appear in multiple order-detail records.

## Features and SQL Operations

### 1. Database and Table Creation

- Creates the `ecommerce_store` database if it does not exist.
- Selects the database for subsequent queries.
- Creates four related tables.
- Defines primary keys, foreign keys, and data constraints.

### 2. Insert Records

The project inserts sample data into all four tables.

- Five customers
- Six initial products
- Six orders
- Eight order-detail records

The script also inserts and removes a temporary customer and a temporary order to demonstrate deletion.

### 3. Retrieve Records

Uses `SELECT` queries to display table data and retrieve specific records.

Examples include finding Alice's customer record and displaying the details of a particular customer, product, or order.

### 4. Update Records

Demonstrates updating existing data, including:

- Changing a customer's address.
- Updating a product's price.
- Updating an order's total amount.

### 5. Delete Records

Demonstrates deleting temporary records and removing products with zero stock.

### 6. Filter and Sort Data

Uses `WHERE`, `BETWEEN`, and `ORDER BY` to:

- Find products within a price range.
- Display products from highest to lowest price.
- Find orders placed within the last 30 days.
- Retrieve records using specific conditions.

### 7. Aggregate Functions

Uses SQL aggregate functions to calculate:

| Function | Purpose |
|---|---|
| `COUNT()` | Counts matching records |
| `SUM()` | Calculates total revenue or quantity |
| `AVG()` | Calculates the average order amount |
| `MAX()` | Finds the highest value |
| `MIN()` | Finds the lowest value |

### 8. Subqueries

Uses nested queries to find the most expensive and cheapest products based on their prices.

### 9. JOIN and GROUP BY

Combines `OrderDetails` and `Products` to calculate the total quantity ordered for each product and display the top three products by quantity.

### 10. Date Functions

Uses `CURDATE()` and `DATE_SUB()` to generate sample order dates relative to the current date and retrieve recent orders.

## Important SQL Concepts Used

- `CREATE DATABASE`
- `CREATE TABLE`
- `INSERT INTO`
- `SELECT`
- `UPDATE`
- `DELETE`
- `WHERE`
- `BETWEEN`
- `ORDER BY`
- `GROUP BY`
- `LIMIT`
- `JOIN`
- Subqueries
- Aggregate functions
- Date functions
- Primary keys and foreign keys
- `CHECK`, `UNIQUE`, `NOT NULL`, and `DEFAULT` constraints
- `ON UPDATE CASCADE`
- `ON DELETE CASCADE`
- `ON DELETE RESTRICT`

## How to Run the Project

### Step 1: Install MySQL

Install MySQL Server and MySQL Workbench on your computer.

### Step 2: Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### Step 3: Open the SQL File

Open your project SQL script in the MySQL Workbench SQL Editor.

Suggested filename:

`ecommerce_store.sql`

### Step 4: Execute the Script

Execute the SQL script. It will create the database, create the tables, insert the sample records, and run the queries in sequence.

### Step 5: Check the Results

View the result grids in MySQL Workbench to check customer information, products, orders, and the results of the analysis queries.

**Important:** The script drops and recreates the four tables at the beginning. Running it again will remove existing data in those tables and replace it with the sample data. Do not execute it on a database containing important records.

## Project Structure

```text
E-Commerce-Store/
|
|-- ecommerce_store.sql
|-- README.md
```

## Expected Results

After running the script successfully, you can view:

- Customer records and updated addresses.
- Product records sorted by price.
- Products within a specified price range.
- The most expensive and cheapest products.
- Orders for a selected customer.
- Highest, lowest, and average order amounts.
- Orders placed within the last 30 days.
- Total revenue calculated from order details.
- The top three products by total quantity ordered.
- The number of times a particular product appears in order details.

The results involving order dates depend on the date when the SQL script is executed.

## Learning Outcomes

By completing this project, I learned how to:

- Design a relational database with multiple tables.
- Create primary key and foreign key relationships.
- Insert, update, delete, and retrieve records.
- Apply constraints to maintain data integrity.
- Filter and sort records using SQL.
- Use aggregate functions for data analysis.
- Write subqueries and join multiple tables.
- Group data and calculate product sales quantities.
- Use date functions to retrieve recent orders.
- Execute SQL scripts using MySQL Workbench.

## Conclusion

The E-Commerce Store Database Management System is a practical SQL project that demonstrates how an online store's basic data can be organized and analyzed using MySQL.

It provides hands-on experience with database creation, table relationships, data manipulation, constraints, joins, subqueries, aggregate functions, and date-based queries. The project strengthens the fundamental SQL skills required for database management and further application development.

## Author

Meet Prajapati