-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the database
\c OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


--#BASIC QUERY

--1) Retrieve all books in the "Fiction" genre:

select *from books
where genre='Fiction';

--2) Find the book published after the year 1950

select *from books
where published_year>1950;

--3) List of all the customer from canada

select *from customers
where country='Canada';

--4) Show order place in November 2023
select *from orders
where order_Date BETWEEN  '2023-10-01' AND '2023-10-30';

--5) Retrieve the total stock of books available

select sum(stock) AS Total_stock
From books;

--6)Find the details of the most expensive books.

select *from books
order by price DESC
LIMIT 1;


--7)Show all customer who ordered more than 1 quantity of a book
 select *from orders
 where quantity >1;


--8) Retrieve all orders where the total amount exceeds $20
select *from orders
where total_amount >20;

--9) Find all genres available inthe Book table

select distinct genre from books;

--10) Find the book with the lowest stock
select *from books 
order by stock asc
limit 1;

--11) Calculate the total revenue generated from all orders
select sum(total_amount)AS Tota_revenue
from orders;






--# ADVANCE QUERY

--1) Retrive the total number of book sold for each genre


select b.genre, sum(o.quantity) as total_bool_sold
from books b
join
orders o
on b.book_id=o.book_id
group by b.genre;

--2) Find the average price of books in the "Fantasy" genre.


select avg(price) as average_price
from books
where genre='Fantasy';


--3) List the customer who have placed at least 2 orders
 select c.customer_id, c.name, count(o.order_id) as order_count
 from customers c
 join
 orders o
 on c.customer_id=o.customer_id
 group by c.customer_id, c.name
having count(order_id)>=2;

--4) Find the most frequently ordered book.

select o.book_id, b.title, count(o.order_id) as order_count
from orders o
join
books b
on o.book_id=b.book_id
group by o.book_id, b.title
order by order_count desc
limit 1;


--5) Show the top 3 most expensive books of " fantasy" Genre

select book_id, title, price
from books
where genre='Fantasy'
order by price desc limit 3;


--6) Retrieve the total quantity of books sold by each author

select b.author, sum(o.quantity) as total_book_sold
from books b
join
orders o
on b.book_id=o.book_id
group by b.author;

--7)List the cities where customer who spend over $30 are located.


select c.city, o.total_amount
from customers c
join
orders o
on c.customer_id=o.customer_id
where o.total_amount>30
order by o.total_amount ;

--8) Find the customer who spend the most on order

select c.customer_id, c.name, sum(o.total_amount) as total_spend
from customers c
join
orders o
on c.customer_id=o.customer_id
group by c.customer_id, c.name
order by total_spend desc limit 1;


--9) Calulate the stock remaining after full-filling all order

select b.book_id, b.title, b.stock, coalesce(Sum(o.quantity),0) as order_quantity,
		b.stock-coalesce(sum(o.quantity),0) AS order_quantity
		from books b
		left join
		orders o
		on b.book_id =o.book_id
		group by b.book_id
		order by b.book_id;
	   
     

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
