# Online Bookstore Data Analysis Using PostgreSQL

## Project Overview

This project analyzes an online bookstore database using PostgreSQL to explore books, customers, orders, sales, revenue, inventory, and customer purchasing behavior.

The analysis uses three related tables and SQL queries to answer practical business questions about bookstore operations and sales.

## Database

The project uses PostgreSQL with the database:

`onlinebookstore`

The analysis uses the following tables:

- `Books`
- `Customers`
- `Orders`

The tables are connected using primary key and foreign key relationships.

## Business Questions

- Which books belong to the Fiction genre?
- Which books were published after 1950?
- Which customers are from Canada?
- What orders were placed in November 2023?
- What is the total stock of books?
- Which is the most expensive book?
- Which orders contain more than one book?
- Which orders have a total amount greater than $20?
- What genres are available?
- Which book has the lowest stock?
- What is the total revenue generated from all orders?
- How many books were sold in each genre?
- What is the average price of Fantasy books?
- Which customers have placed at least two orders?
- Which book is ordered most frequently?
- What are the top 3 most expensive Fantasy books?
- How many books were sold by each author?
- Which cities have customers who spent more than $30?
- Which customer spent the most?
- How much stock remains after fulfilling orders?

## Analysis Performed

### Book Analysis

- Filtered books by genre
- Identified books published after 1950
- Found the most expensive and lowest-stock books
- Calculated average book prices
- Identified the top 3 most expensive Fantasy books
- Listed available book genres

### Customer Analysis

- Identified customers by country
- Found customers with at least two orders
- Identified the highest-spending customer
- Analyzed cities of customers with higher-value orders

### Order & Sales Analysis

- Analyzed orders by date
- Calculated total revenue
- Calculated books sold by genre
- Calculated books sold by author
- Identified the most frequently ordered book
- Analyzed orders with quantities greater than one
- Analyzed orders exceeding $20

### Inventory Analysis

- Calculated total book stock
- Compared ordered quantities with available stock
- Calculated remaining stock after fulfilling orders

## SQL Concepts Used

- `CREATE TABLE`
- `DROP TABLE`
- `SELECT`
- `WHERE`
- `JOIN`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `LIMIT`
- `DISTINCT`
- `COUNT()`
- `SUM()`
- `AVG()`
- `ROUND()`
- `COALESCE()`
- `EXTRACT()`
- `BETWEEN`
- Aggregate Functions
- Primary Keys
- Foreign Keys
- Data Aggregation

## Key Skills Demonstrated

- PostgreSQL Data Analysis
- Bookstore Sales Analysis
- Customer Analysis
- Revenue Analysis
- Inventory Analysis
- Relational Database Analysis
- Multi-Table Joins
- SQL Aggregation
- Business-Oriented Data Analysis

## Project Files

- `last satis dhsawlw pg project.sql` — PostgreSQL queries used for the online bookstore analysis
- `books.csv` — Book information
- `customers.csv` — Customer information
- `orders.csv` — Order information

## Project Structure

```text
online-bookstore-sql-analysis/
│
├── README.md
├── last satis dhsawlw pg project.sql
├── books.csv
├── customers.csv
└── orders.csv
