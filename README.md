# Online-Bookstore-SQL-Project
📚 Online Bookstore Management System | SQL Project
📌 Project Overview

The Online Bookstore Management System is a MySQL-based database project designed to manage bookstore operations, including book inventory, customer information, order tracking, and sales analysis.

This project demonstrates the practical application of SQL queries to extract meaningful business insights, analyze customer purchasing behavior, monitor inventory, and evaluate bookstore sales performance.

🎯 Project Objectives
Manage book information, pricing, and inventory.
Maintain customer records and contact information.
Track customer orders and book purchases.
Analyze total sales and revenue generated.
Identify popular books, authors, and genres.
Calculate remaining book stock after fulfilling orders.
Generate insights to support business decisions.
🗄️ Database Structure

The database consists of three relational tables:

Table Name	Description
Books	Stores book details, including title, author, genre, publication year, price, and stock.
Customers	Stores customer information, including name, email, phone, city, and country.
Orders	Stores customer orders, book IDs, order dates, quantities, and total amounts.
Entity Relationships
Each customer can place multiple orders.
Each book can appear in multiple orders.
The Orders table connects the Books and Customers tables through foreign keys.
🛠️ Technologies Used
Technology	Purpose
MySQL	Database management and SQL queries
MySQL Workbench	SQL development and execution
CSV	Dataset storage and data import
GitHub	Project version control and documentation
📂 Project Files
text
Online-Bookstore-SQL-Project/
│
├── Online_Bookstore.sql
├── Books.csv
├── Customers.csv
├── Orders.csv
└── README.md

File Name	Description
Online_Bookstore.sql	Database creation, table definitions, and SQL queries.
Books.csv	Dataset containing book information.
Customers.csv	Dataset containing customer information.
Orders.csv	Dataset containing customer order information.
README.md	Project documentation and execution instructions.
🔍 SQL Concepts Covered

This project demonstrates the following SQL concepts:

Database Operations: CREATE DATABASE, USE
Table Creation: CREATE TABLE
Constraints: Primary Keys and Foreign Keys
Data Retrieval: SELECT, WHERE
Sorting and Filtering: ORDER BY, LIMIT, BETWEEN
Aggregate Functions: SUM(), AVG(), COUNT()
Grouping: GROUP BY, HAVING
Joins: INNER JOIN, LEFT JOIN
Duplicate Removal: DISTINCT
NULL Handling: COALESCE()
📊 Business Questions & SQL Analysis

The project answers the following business questions using SQL queries:

Basic SQL Analysis
Retrieve all books belonging to the Fiction genre.
Find books published after 1950.
List customers from Canada.
Retrieve orders placed in November 2023.
Calculate the total stock of available books.
Find the most expensive book.
Identify orders containing more than one book.
Retrieve orders with a total amount exceeding $20.
List all unique book genres.
Find the book with the lowest stock.
Calculate the total revenue generated from all orders.
Advanced SQL Analysis
Calculate the total number of books sold for each genre.
Find the average price of books in the Fantasy genre.
Identify customers who have placed at least two orders.
Find the most frequently ordered book.
Retrieve the top three most expensive Fantasy books.
Calculate the total quantity of books sold by each author.
Identify cities where customers placed orders exceeding $30.
Find the customer who spent the most on orders.
Calculate the remaining stock after fulfilling all orders.
⚙️ How to Run the Project

Follow these steps to execute the project on your local system:

Step 1: Install MySQL

Install MySQL Server and MySQL Workbench.

Step 2: Clone the Repository

Open your terminal and execute:

bash
git clone 


Step 3: Open the SQL File

Launch MySQL Workbench.
Open Online_Bookstore.sql.
Execute the database and table creation statements.

Step 4: Import CSV Files

Import the following CSV datasets into their respective tables:

Books.csv → Books
Customers.csv → Customers
Orders.csv → Orders

Make sure the CSV column order and data types match the table structure.

Step 5: Execute SQL Queries

Run the queries in MySQL Workbench to explore the bookstore database and perform sales analysis.

💡 Key Insights

Using the SQL queries, the database can help identify:

Popular book genres based on sales quantity.
Best-selling books based on order quantities.
Authors generating higher book sales.
Customers contributing the most revenue.
Customer purchasing patterns.
Current inventory levels and remaining stock.
