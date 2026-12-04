Use college;
CREATE TABLE products(
   productID INT PRIMARY KEY,
   productName VARCHAR(50),
   Category VARCHAR(30),
   Price DECIMAL(10,2),
   Quantity INT,
   Brand VARCHAR(30),
   Discount DECIMAL(5,2)
);

INSERT INTO products VALUES
(1,'Laptop','Electronics',55000,10,'Dell',10),
(2,'Mobile','Electronics',25000,20,'samsung',5),
(3,'Headphones','Accessories',2000,50,'sony',15),
(4,'Keyboard','Accessories',1500,30,'Logitech',10),
(5,'Mouse','Accessories',800,60,'Hp',5),
(6,'Smart watch','Electronics',5000,15,'Apple',10),
(7,'Tablet','Electronics',30000,12,'Samsung',0),
(8,'Office chair','Furniture',8000,8,'Nilkamal',12),
(9,'Study Table','Furniture',12000,5,'IKEA',10),
(10,'Water bottle','Home',500,100,'Milton',5),
(11,'Refrigerator','Appliances',35000,7,'LG',15),
(12,'Washing machine','Appliances',20000,9,'Samsung',10),
(13,'Microwave','Appliances',12000,6,'IFB',8),
(14,'Television','Electronics',45000,4,'Sony',12),
(15,'Power Desk','Accessories',1000,40,'MI',5),
(16,'Camera','Electronics',60000,3,'canon',15),
(17,'Printer','Electronics',15000,18,'Hp',19),
(18,'Sofa','Furniture',25000,2,'IKEA',12),
(19,'Mixer Grinder','Appliances',3500,20,'Philips',5),
(20,'Dining table','Furiniture',10000,4,'Nilkamal',10),
(21,'Air conditioner','Appliances',42000,5,'LG',15),
(22,'Bluetooth speaker','Accessories',3000,25,'JBL',10),
(23,'External Hardisk','Electronics',6500,18,'Seagate',8),
(24,'Webcam','Accessories',2500,15,'Logitech',5),
(25,'Ceiling fan','Home',2500,12,'Havells',10),
(26,'Electronic kettle','Home',1800,30,'Prestige',5),
(27,'Shoes','Fashion',2500,20,'Nike',10),
(28,'Uapack','Fashion',1500,15,'Pune',8),
(29,'Smart watch pro','Electronics',9000,10,'Apple',NULL),
(30,'Gaming mouse','Accessories',3500,15,'Logitech',NULL);

select* from products;
select*from products where price >= 50000

clauses;
1.distinct : a distinct is used to retrive unique values by eliminating duplicate records from the result

select distinct category from products;
select distinct brand from products;

2.Where clause : Where clause is used to filter the records based on a specified condition.

select*from products where category="Electronics";
select*from products where price>10000;

3. Order by :  When you want to arrange the data in ascending and descending order
4. Group by : Used with aggregation to calculate the data 

Operatorts :
arithmetic operator
relational operators/Comparison operator
logical operator
between 
not between 
in(include)
not in(exclude)
is null
is not null
like
not like

select productname,price,price+500 as increase price from products;
select productname,price,quantity,price*quantity as total_stock_value from products;
select*from products where category<>'Electronics';
select*from products where quantity>=20;
select*from products where Brand in('Dell','Apple','Hp');
select*from products where Brand not in('Dell','Apple','Hp');
select*from products where price between 20000 and 40000;
select*from products where category='Electronics' and price>20000;
select*from products where Discount is NULL;
select*from products where Discount is not NULL;

like operator is used to extract the pattern of the operator: two wildcards is there--,%

select*from products where productaname like 's%'
select*from products where productname like '%s';
select*from products where productname like '%s%';









