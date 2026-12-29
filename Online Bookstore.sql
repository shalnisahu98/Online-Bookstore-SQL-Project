CREATE DATABASE OnlineBookstore;

USE OnlineBookstore;

/*Books table*/
CREATE TABLE Books (
    Book_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price DECIMAL(10,2),
    Stock INT
);

/*Customers table*/
CREATE TABLE Customers (
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

/*Orders table*/
CREATE TABLE Orders (
    Order_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),

    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID),

    FOREIGN KEY (Book_ID)
    REFERENCES Books(Book_ID)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

/*SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/user/Desktop/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);*/

/* 1) Retrieve all books in the "Fiction" genre:*/
SELECT * FROM Books
WHERE Genre = "Fiction";

/*2) Find books published after the year 1950:*/
SELECT * FROM Books
WHERE Published_Year > 1950;

/* 3) List all customers from the Canada:*/
SELECT * FROM Customers
WHERE Country ='Canada';

/* 4) Show orders placed in November 2023:*/
SELECT * FROM Orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

/* 5) Retrieve the total stock of books available:*/
SELECT SUM(Stock) AS total_stock
FROM Books;

/* 6) Find the details of the most expensive book:*/
SELECT * FROM Books
ORDER BY Price DESC
LIMIT 1;

/* 7) Show all customers who ordered more than 1 quantity of a book:*/
SELECT * FROM Orders
WHERE Quantity > 1;

/* 8) Retrieve all orders where the total amount exceeds $20:*/
SELECT * FROM Orders
WHERE Total_Amount >20;

/* 9) List all genres available in the Books table:*/
SELECT DISTINCT Genre FROM Books;

/* 10) Find the book with the lowest stock:*/
SELECT * FROM Books 
ORDER BY Stock 
LIMIT 1;

/* 11) Calculate the total revenue generated from all orders:*/
SELECT SUM(Total_Amount) AS revenue
FROM Orders;

/*Advance queries*/
/* 1) Retrieve the total number of books sold for each genre:*/
SELECT b.Genre , SUM(o.Quantity) As total_books_sold
FROM Orders As o
JOIN Books AS b
ON o.Book_ID = b.Book_ID
GROUP BY b.Genre
ORDER BY b.Genre DESC;

/*2) Find the average price of books in the "Fantasy" genre:*/
SELECT AVG(Price) As average_price_book
FROM Books
WHERE Genre ='Fantasy';

/* 3) List customers who have placed at least 2 orders:*/
SELECT o.Customer_ID,COUNT(o.Order_ID)AS Order_count,c.Name
FROM Orders As o
JOIN Customers As c
ON o.Customer_ID = c.Customer_ID
GROUP BY o.Customer_ID, c.Name
HAVING COUNT(Order_ID) >=2;


SELECT Customer_ID,COUNT(Order_ID) AS order_count
FROM Orders
GROUP BY Customer_ID
HAVING COUNT(Order_ID)>=2;

/*4) Find the most frequently ordered book:*/
SELECT COUNT(o.Order_ID) AS order_count, o.Book_ID,b.Title
FROM Orders AS o
JOIN Books As b
ON o.Book_ID = b.Book_ID
GROUP BY Book_ID,Title
ORDER BY order_count DESC LIMIT 1;


SELECT Book_ID,COUNT(Order_ID) AS order_count
FROM Orders
GROUP BY Book_ID
ORDER BY order_count DESC LIMIT 1;

/*5) Show the top 3 most expensive books of 'Fantasy' Genre :*/
SELECT * FROM Books
WHERE Genre ='Fantasy'
ORDER BY Price DESC LIMIT 3;

/*6) Retrieve the total quantity of books sold by each author:*/
SELECT b.Author, SUM(o.Quantity) AS total_q_booksold
FROM Orders AS o
JOIN Books AS b
ON o.Book_ID = b.Book_ID
GROUP BY b.author;

/*7) List the cities where customers who spent over $30 are located:*/
SELECT DISTINCT c.City,Total_Amount
FROM Orders AS o
JOIN Customers AS c
ON o.Customer_ID = c.Customer_ID
WHERE o.Total_Amount>30;

/* 8) Find the customer who spent the most on orders:*/
SELECT c.Customer_ID,c.Name,SUM(o.Total_Amount) As Customer_spent
FROM Orders AS o
JOIN Customers AS c
ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID,c.Name
ORDER BY Customer_spent DESC LIMIT 1;


SELECT Customer_ID,SUM(Total_Amount) AS Customer_spent
FROM Orders
GROUP BY Customer_ID
ORDER BY Customer_spent DESC LIMIT 1;

/*9) Calculate the stock remaining after fulfilling all orders:*/
SELECT
    b.Book_ID,
    b.Title,
    b.Stock AS Original_Stock,
    COALESCE(SUM(o.Quantity), 0) AS Total_Ordered,
    b.Stock - COALESCE(SUM(o.Quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o
ON b.Book_ID = o.Book_ID
GROUP BY
    b.Book_ID,
    b.Title,
    b.Stock;