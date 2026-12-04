create database joins;
use joins;
CREATE TABLE Customers(
   Customer_id INT PRIMARY KEY,
   First_name VARCHAR(50),
   Last_name VARCHAR(30),
   Email VARCHAR(100),
   Phone VARCHAR(20),
   City VARCHAR(50)
);
CREATE TABLE Restaurants(
 restaurant_id INT PRIMARY KEY,
 restaurant_name VARCHAR(100),
 Cuisine VARCHAR(50),
 Phone VARCHAR(20),
 City VARCHAR(50),
 rating DECIMAL(2,1)
);
CREATE TABLE orders(
  Order_id INT PRIMARY KEY,
  Customer_id INT,
  Restaurant_id INT,
  Order_date DATE,
  Total_amount DECIMAL(8,2),
  Order_status VARCHAR(20),
  FOREIGN KEY(Customer_id)references Customers(customer_id),
  foreign key(restaurant_id) references restaurants(restaurant_id)
);

INSERT INTO customers VALUES
(1, 'Ava', 'Johnson', 'ava.j@example.com', '555-0101', 'Austin'),
(2, 'Liam', 'Smith', 'liam.s@example.com', '555-0102', 'Dallas'),
(3, 'Mia', 'Brown', 'mia.b@example.com', '555-0103', 'Houston'),
(4, 'Noah', 'Davis', 'noah.d@example.com', '555-0104', 'Austin'),
(5, 'Emma', 'Wilson', 'emma.w@example.com', '555-0105', 'San Antonio'),
(6, 'Oliver', 'Taylor', 'oliver.t@example.com', '555-0106', 'Dallas'),
(7, 'Sophia', 'Anderson', 'sophia.a@example.com', '555-0107', 'Houston'),
(8, 'Elijah', 'Thomas', 'elijah.t@example.com', '555-0108', 'Austin'),
(9, 'Isabella', 'Moore', 'isabella.m@example.com', '555-0109', 'Dallas'),
(10, 'James', 'Martin', 'james.m@example.com', '555-0110', 'Houston'),
(11, 'Amelia', 'Jackson', 'amelia.j@example.com', '555-0111', 'Austin'),
(12, 'Lucas', 'White', 'lucas.w@example.com', '555-0112', 'San Antonio'),
(13, 'Harper', 'Harris', 'harper.h@example.com', '555-0113', 'Dallas'),
(14, 'Benjamin', 'Clark', 'ben.c@example.com', '555-0114', 'Houston'),
(15, 'Evelyn', 'Lewis', 'evelyn.l@example.com', '555-0115', 'Austin'),
(16, 'Henry', 'Robinson', 'henry.r@example.com', '555-0116', 'Dallas'),
(17, 'Abigail', 'Walker', 'abigail.w@example.com', '555-0117', 'San Antonio'),
(18, 'Alexander', 'Young', 'alex.y@example.com', '555-0118', 'Houston'),
(19, 'Ella', 'Allen', 'ella.a@example.com', '555-0119', 'Austin'),
(20, 'Daniel', 'King', 'daniel.k@example.com', '555-0120', 'Dallas');

INSERT INTO restaurants VALUES
(1, 'Oak Street Pizza', 'Italian', '555-0201', 'Austin', 4.5),
(2, 'Lone Star Tacos', 'Mexican', '555-0202', 'Dallas', 4.2),
(3, 'Bayou Grill', 'American', '555-0203', 'Houston', 4.0),
(4, 'Sakura Sushi', 'Japanese', '555-0204', 'Austin', 4.7),
(5, 'Curry House', 'Indian', '555-0205', 'San Antonio', 4.3),
(6, 'Green Garden', 'Vegetarian', '555-0206', 'Dallas', 4.1),
(7, 'Pho Central', 'Vietnamese', '555-0207', 'Houston', 4.4),
(8, 'Burger Barn', 'American', '555-0208', 'Austin', 3.9),
(9, 'Pasta Corner', 'Italian', '555-0209', 'Dallas', 4.6),
(10, 'Taco Fiesta', 'Mexican', '555-0210', 'Houston', 4.0),
(11, 'Golden Dragon', 'Chinese', '555-0211', 'Austin', 4.2),
(12, 'Mediterranean Table', 'Mediterranean', '555-0212', 'San Antonio', 4.5),
(13, 'Seoul Kitchen', 'Korean', '555-0213', 'Dallas', 4.3),
(14, 'The Smokehouse', 'Barbecue', '555-0214', 'Houston', 4.6),
(15, 'Crepe Avenue', 'French', '555-0215', 'Austin', 4.1),
(16, 'Cedar Bakery', 'Bakery', '555-0216', 'Dallas', 4.0),
(17, 'Island Jerk', 'Caribbean', '555-0217', 'San Antonio', 4.4),
(18, 'Noodle Market', 'Thai', '555-0218', 'Houston', 4.2),
(19, 'City Deli', 'Deli', '555-0219', 'Austin', 3.8),
(20, 'Firestone Pizza', 'Italian', '555-0220', 'Dallas', 4.5);

INSERT INTO orders VALUES
(1, 1, 1, '2026-10-01', 28.50, 'Delivered'),
(2, 2, 2, '2026-10-02', 19.75, 'Delivered'),
(3, 3, 3, '2026-10-03', 34.20, 'Preparing'),
(4, 4, 4, '2026-10-04', 42.00, 'Delivered'),
(5, 5, 5, '2026-10-05', 25.50, 'Cancelled'),
(6, 6, 6, '2026-10-06', 17.25, 'Delivered'),
(7, 7, 7, '2026-10-07', 22.80, 'Preparing'),
(8, 8, 8, '2026-10-08', 16.50, 'Delivered'),
(9, 9, 9, '2026-10-09', 31.40, 'Delivered'),
(10, 10, 10, '2026-10-10', 21.00, 'Preparing'),
(11, 11, 11, '2026-10-11', 27.90, 'Delivered'),
(12, 12, 12, '2026-10-12', 39.50, 'Delivered'),
(13, 13, 13, '2026-10-13', 24.75, 'Cancelled'),
(14, 14, 14, '2026-10-14', 36.20, 'Delivered'),
(15, 15, 15, '2026-10-15', 18.60, 'Preparing'),
(16, 16, 16, '2026-10-16', 14.25, 'Delivered'),
(17, 17, 17, '2026-10-17', 29.90, 'Delivered'),
(18, 18, 18, '2026-10-18', 23.50, 'Preparing'),
(19, 19, 19, '2026-10-19', 15.80, 'Delivered'),
(20, 20, 20, '2026-10-20', 32.00, 'Delivered');

select*from customers;
select*from restaurants;
select*from orders;

--joins are two types: 
1.Implicit--full outer join,inner join,left join,right join
2.Explicit--self join and cross join

inner join: returns the matching records from the two tables
1.display the customer and orders
select customers.customer_id,customer.first_name,orders.order_id,order.total_amount from customers.inner join orders on customers.customer_id=orders.customer_id;
select c.customer_id,c.first_name,o.order_id,o.total_amount from customers c inner join orders o on c.customer_id=o.customer_id;

2.restuarant names and their orders
select r.restuarant_id,r.restaurant_name,r.cuisine,o.order_id,o.total_amount from restuarants r inner join orders on one r.restaurant_id=o.restaurant_id;
select customers.customer_id,orders.order_id,orders.total_amount from customers inner join orders on customers.customer_id=orders.customer_id where orders.total_amount>25;

left join : display all customers and their order details
select customer_id,c.first_name,c.last_name,o.order_id,o.total_amount from customers c left join orders o on c.customer_id=o.customer_id;

--display all restaurants,including restaurants that have not received the orders.
select r.restaurant_id,r.restaurant_name,o.order_id,o.customer_id,o.order_date,o.total_amount,o.order_status from restaurants r left join order o on r.restauarant_id=o.restauarant_id;

--display all orders with customers details
select c.first_name,c.last_name,o.order_id,o.tatal_amount from customers c right join orders o on c.customer_id=o.customer_id;

--display all customers and all orders.
select c.customer_id,c.first_name,o.order_id,o.total_amount from customers c left join orders o on c.customer_id=o.customer_id;

cross join:  every row of first table is connected with every row of the second table

--display all the possible rows of customers and restauarants combination
select c.first_name,r.restauarant_name from customers c cross join restaurants r;

--self join is a type of join in which a table is joined with itself we use self-join when we want to compare records within the same table

select*from customers;

--display the customers belongs to the same city
select c1.customer_id,c1.first_name as customer1,c2.first_name as customer2,c1.city from customers c1 inner join customersc2 on c1.city=c2.city;

--find the restauarants saving the same cuisine

select*from restaurants
select r1.restauarants_id,r1.restauarants_name as restaurant1,r2.restauarant_name as restauaranat2,r1.cuisine from restuarants r1 inner join restauarants r2 on r1.cuisine=r2.cuisine;

--built in functions in sql
1.String Function
2.Numeric Function
3.Date and Time Function
4.Aggregate function
5.Mathematical function
6.Conversion function
7.Null function

--string function:
1.UPPER()
 select upper("mysql")as upper_case;
2.LOWER()
 select lower("mysql")as lower_case;
3.LENGTH()
 select length ("sql database")as total_len;
4.concat()
 select concat("Thareena",'',"laluprasad")as full_name;
CONCAT_WS
select concat_ws('_',"2026","11","11")as join_date;
substring()
 select substring('sql programming language',1,4)as sub_string;
left()
 select left('python',3)as extracted;
reverse()
 select reverse('I Love sql')as reverse_statement;
replace()
 select replace("I like sql","sql","python")as replaced;
 
 math functions:
s()--absolute value
   select abs(_25);
ceil()
   select ceil(25.6);
floor()
   select floor(25.6);
round()
   select round(25.678,2);
truncate()
  select truncate(25678,2);
mod()to extract the remainder
  select mod(5,2);
--power()
  select power(2,3);
  select sqrt(64);
  
--date functions
select now();
select current_date();
select current_time();
select year('2026-11-11');
select month('2026-11-11');
select day('2026-11-11');
select dayname('2026-11-11');
select monthname(now());

date_add
select date_add(now(),interval 10 day);
select date_sub(now(),interval 1 month);

date_diff
select date_diff("2026-11-11",'2026-09-12");

  



