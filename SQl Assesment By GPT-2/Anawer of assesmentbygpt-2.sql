create database assesmentbygpt_2;


use assesmentbygpt_2;

create table customers (
customerid int not null,
firstname varchar(50),
lastname varchar(50),
country varchar(50),
signupdate text
);

select * from products;

create table orderitems (
orderid int not null,
productid int not null,
quantity int not null
);

create table orders (
orderid int not null,
customerid int not null,
orderdate text,
totalamount int not null
);


create table products (
productid int not null,
productname varchar(50),
category varchar(50),
price int not null
);

-- questions

-- Show all customers from Bangladesh.

SELECT * FROM customers WHERE country = 'Bangladesh';

-- List all orders above 200 USD, sorted by highest total first.

select orderid, totalamount 
from orders 
where totalamount> 200
order by totalamount desc;

-- Find the total revenue from all orders.

select sum(totalamount) as total_revenue from orders;

-- Find the total amount spent by each customer.

select c.customerid, c.firstname, c.lastname, sum(o.totalamount) as total_spent
from orders o join customers c on o.customerid = c.customerid
group by c.customerid, c.firstname, c.lastname
order by total_spent desc;

-- Show each customer’s name with their total order amount.

select c.firstname, c.lastname, sum(o.totalamount) as total_spent
from orders o join customers c on o.customerid = c.customerid
group by c.firstname, c.lastname
order by total_spent desc;

-- List all orders with product names and quantities.

select o.orderid, p.productname, o.quantity from orderitems o
join products p on o.productid = p.productid
order by o.quantity desc;

-- Find the average order value for each country.

select c.country as county, round(avg(o.totalamount),2) as total_amount 
from orders o join customers c on c.customerid = o.customerid
group by country order by total_amount desc;

-- Who spent the most in total?

select c.customerid, c.firstname, c.lastname, sum(o.totalamount) as most_spent
from orders o join customers c on c.customerid = o.customerid
group by c.customerid, c.firstname, c.lastname 
order by most_spent desc limit 1;  

-- Show the total quantity sold per product category.

select p.category as category, sum(o.quantity)as total_quantity
from orderitems o join products p on p.productid = o.productid
group by category order by total_quantity desc;

-- Find how many orders were made in March 2023.

select count(*) as total_order_in_march_2023 from orders
where orderdate between "2023-3-1" and "2023-3-31";





