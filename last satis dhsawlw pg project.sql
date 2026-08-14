DROP TABLE IF EXISTS Books;
--creating books table 

CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

--creating customers table 

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

--creating orders table 

CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

select * from books;

select * from customers;

select * from orders;

select count(*) from books;

select count(*) from customers;

select count(*) from orders;


-- 1) Retrieve all books in the "Fiction" genre:

select *
from books
where genre='Fiction';

-- 2) Find books published after the year 1950:

select * from books 
where published_year>1950;


-- 3) List all customers from the Canada:

select * from customers
where country='Canada';

-- 4) Show orders placed in November 2023:

select * from orders 
where extract(year from order_date)=2023
and extract(month from order_date)=11;

--other method

select * from orders
where order_date between '2023-11-01' and '2023-11-30';

-- 5) Retrieve the total stock of books available:

select sum(stock) as total_stock
from books;

-- 6) Find the details of the most expensive book:

select * from books
order by price desc
limit 1;


-- 7) Show all customers who ordered more than 1 quantity of a book:

select * from orders
where quantity>1;

--other method

select orders.quantity,customers.name,customers.customer_id from orders
join customers 
on orders.customer_id=customers.customer_id
where orders.quantity>1;


-- 8) Retrieve all orders where the total amount exceeds $20:

select * from orders 
where total_amount>20;

-- 9) List all genres available in the Books table:

select distinct(genre)
from books;

-- 10) Find the book with the lowest stock:

select * from books 
order by stock asc
limit 1;

-- 11) Calculate the total revenue generated from all orders:

select sum(b.price*o.quantity) as total_revenue from books b
join orders o
on b.book_id=o.book_id

--other method

SELECT SUM(total_amount) As Revenue 
FROM Orders;

-- 12) Retrieve the total number of books sold for each genre:

select  genre,sum(quantity) as total_books from books
join orders 
on orders.book_id=books.book_id
group by genre;

-- 13) Find the average price of books in the "Fantasy" genre:

select genre,round(avg(price),2) as avg_price
from books
where genre='Fantasy'
group by genre;

--other method

SELECT AVG(price) AS Average_Price
FROM Books
WHERE Genre = 'Fantasy';

-- 14) List customers who have placed at least 2 orders:

  select c.customer_id,c.name,count(o.order_id) as order_count
  from customers c
  join orders o
  on o.customer_id=c.customer_id
  group by 1,2
  having count(o.order_id)>=2;

-- 15) Find the most frequently ordered book:

select books.book_id,books.title,count(orders.order_id) as freq_ordered
from books
join orders
on books.book_id=orders.book_id
group by books.book_id,books.title
order by 3 desc
limit 1 ;

-- 16) Show the top 3 most expensive books of 'Fantasy' Genre :

select * from books 
where genre='Fantasy'
order by   price desc
limit 3;

-- 17) Retrieve the total quantity of books sold by each author:

select b.author,sum(o.quantity) as total_books_sold
from books b
join orders o 
on o.book_id = b.book_id
group by b.author;

-- 18) List the cities where customers who spent over $30 are located:

SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount > 30;

-- 19) Find the customer who spent the most on orders:


select  c.customer_id,c.name ,sum(o.total_amount) as total_spent
from customers c
join orders o
on c.customer_id=o.customer_id
group by 1,2
order by 3 desc 
limit 1;

-- 20) Calculate the stock remaining after fulfilling all orders:

select b.book_id,b.title,b.stock as total_stock,
coalesce(sum(o.quantity),0) as ordered, 
b.stock-coalesce(sum(o.quantity))as remaining 
from books b
join orders o
on b.book_id=o.book_id
group by b.book_id,b.title;


































