CREATE DATABASE ECommereceD5;
Use ECommereceD5;
CREATE TABLE Ecommerece(
    Order_id INT PRIMARY KEY,
    Customer_name VARCHAR(30),
    Product_name VARCHAR(50),
    Category VARCHAR(30),
    Order_date DATE,
    quantity INT, 
    amount DECIMAL(10,2)
);
INSERT INTO ecommereced5 VALUES
(101,'Ananya','Laptop','Electronics','Banglore','2026-01-01',1,33000),
(102,'Rahul','mobile','Electronics','Mumbai','2026-01-02',2,30000),
(103,'Priya','Headphones','Electronics','Chennai','2026-01-03',1,2500),
(104,'Arjun','Shoes','Fashion','Banglore','2026-01-04',2,4000),
(105,'Sneha','Watch','Fahion','Hyderabad','2026-01-05',1,3500),
(106,'kiran','Tablet','Electronics','mumbai','2026-01-06',1,22000),
(107,'Meera','Dress','Fashion','Chennai','2026-01-07',3,6000),
(108,'Vikram','Refrigerator','Appliances','Banglore','2026-01-08',1,30000),
(109,'Divya','Washing machine','Appliances','Mumbai','2026-01-09',1,25000),
(110,'Rohit','Keyboard','Electronics','Hyderabad','2026-01-10',2,3000),
(111,'Ananya','Mobile','Electronics','Banglore','2026-01-11',1,10000),
(112,'Rahul','Shoes','Fashion','Mumbai','2026-01-12',1,2500),
(113,'Priya','Laptop','Electronics','Chennai','2026-01-13',1,65000),
(114,'Arjun','Watch','Fashion','Banglore','2026-01-14',2,7000),
(115,'Sneha','Microwave','Appliances','Hyderabad','2026-01-15',1,12000),
(116,'Kiran','Headphones','Electronics','Mumbai','2026-01-16',3,75000),
(117,'Meera','Dress','Fashion','Chennai','2026-01-17',2,4000),
(118,'Vikram','Mobile','Electronics','Banglore','2026-01-18',1,25000),
(119,'Divya','Refrigerator','Appliances','Mumbai','2026-01-19',1,15000),
(120,'Rohit','Shoes','Fashion','Hyderabad','2026-01-20',2,5000)

select*from ecommerce;

--Row_number(): assigns a unique sequential number to each order
select*,Row_number()over(order by amount desc)as row_num from ecommerece;

--rank(): rank order based on specific column, equal values will receive same rank number with gaps (skipping)
select*,rank()over(order by amount desc)as order_rank from ecommerce;

--dense_rank(): ranks the orders without skipping rank numbers
secelct*,dense_rank()over(order by amount desc)as order_rank from ecommerce;

--partition by ranks the products separately with each category
select*,rank()over(partition by category order by amount desc)as category_rank from e_commerece;

--ntile(): divides the orders into 4 groups based on order amount
select*ntile(4)over(order by amount desc)as sales-group from ecommerce;

--lead(): displays the next order amount
select*lead(amount)over(order by order_date)as next_amount from ecommerce;
select*lag(amount)over(order by order date)as next-amount from ecommerce;

--running total using sum()
select order_id,order_date,amount,sum(amount),over(order by order_date)as running_total from ecommerce;
select order_id,order_date,amount.avg(amount,over(order_date)as running_total from ecommerce;
select order_id,product_name,category,sum(amount),over(partition by category)as category_sales from ecommerce;

--count()over(): counts the number of oreders placed by each customer
select order_id,product_name,category,count(*)over(partition by customer_name)as total_orders from ecommerce;

first_value()finds the higher order amount in each category
select order_id,product_name,category,amount,first_value(product_name)over(partition by category order by amount desc)as highest_value from ecommerce;
select order_id,product_name,category,amount,last_value(product_name)over(partition by category order by amount desc)as highest_value from ecommerce;



--






   