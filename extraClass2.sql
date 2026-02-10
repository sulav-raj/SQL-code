CREATE TABLE RetailSales (
    SaleID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    SaleDate DATE
);

INSERT INTO RetailSales VALUES
(1, 'Amit Sharma', 'Kathmandu', 'Laptop', 'Electronics', 1, 80000, '2025-01-10'),
(2, 'Amit Sharma', 'Kathmandu', 'Mobile Phone', 'Electronics', 2, 40000, '2025-01-12'),
(3, 'Rina Thapa', 'Pokhara', 'Mobile Phone', 'Electronics', 1, 40000, '2025-01-15'),
(4, 'Suman Karki', 'Kathmandu', 'Office Chair', 'Furniture', 4, 15000, '2025-01-20'),
(5, 'Suman Karki', 'Kathmandu', 'Table', 'Furniture', 1, 20000, '2025-01-22'),
(6, 'Anil Gurung', 'Butwal', 'Laptop', 'Electronics', 2, 80000, '2025-01-25'),
(7, 'Rina Thapa', 'Pokhara', 'Table', 'Furniture', 3, 20000, '2025-01-26');

INSERT INTO RetailSales VALUES
(8,  'Amit Sharma',  'Kathmandu', 'Mouse',        'Electronics', 3, 1200,  '2025-02-01'),
(9,  'Rina Thapa',   'Pokhara',   'Keyboard',     'Electronics', 2, 2500,  '2025-02-02'),
(10, 'Anil Gurung',  'Butwal',    'Office Chair', 'Furniture',   1, 15000, '2025-02-03'),
(11, 'Suman Karki',  'Kathmandu', 'Laptop',       'Electronics', 1, 80000, '2025-02-04'),
(12, 'Bikash Rana',  'Biratnagar','Mobile Phone', 'Electronics', 2, 40000, '2025-02-05'),
(13, 'Bikash Rana',  'Biratnagar','Table',        'Furniture',   1, 20000, '2025-02-06'),
(14, 'Nisha Adhikari','Kathmandu','Keyboard',     'Electronics', 3, 2500,  '2025-02-07'),
(15, 'Nisha Adhikari','Kathmandu','Mouse',        'Electronics', 5, 1200,  '2025-02-07'),
(16, 'Anil Gurung',  'Butwal',    'Table',        'Furniture',   2, 20000, '2025-02-08'),
(17, 'Rina Thapa',   'Pokhara',   'Office Chair', 'Furniture',   2, 15000, '2025-02-09'),
(18, 'Amit Sharma',  'Kathmandu', 'Table',        'Furniture',   1, 20000, '2025-02-10'),
(19, 'Bikash Rana',  'Biratnagar','Laptop',       'Electronics', 1, 80000, '2025-02-11'),
(20, 'Suman Karki',  'Kathmandu', 'Mouse',        'Electronics', 4, 1200,  '2025-02-12');

--1.Display total quantity sold for each ProductName.
select productname, sum(quantity) as unit_sold from RetailSales group by productname

--2.Show total sales amount (Quantity * UnitPrice) for each ProductName.
select  productname, sum(quantity * unitprice) as total_sales from RetailSales group by productname

--3.Find the total number of sales records for each City.
select city,count(*) as TotalSales from RetailSales group by city

--4.Display the total quantity sold by each CustomerName.
select customername, sum(quantity) as total_quantity from retailsales group by customername

--5.Show category-wise total quantity sold.
select category, sum(quantity) as TotalQuantity from retailsales group by category

--6.Find the minimum unit price for each Category.
select category, min(unitprice) as mini_price from retailsales group by category

--7.Display the maximum unit price for each ProductName.
select productname, max(unitprice) as max_price from retailsales group by productname

--8.Show the average unit price of products for each Category
select category, avg(unitprice) as Avg_Price from retailsales group by category

--9.Display total sales amount for each City.
select  city, sum(quantity * unitprice) as total_sales from RetailSales group by city

--10.Count how many times each ProductName was sold.
select productname, count(*) as no_of_prod_sold from retailsales group by productname

--11.Display products whose total quantity sold is greater than 3.
select ProductName, sum(quantity) as TotalQuantity
from retailsales group by ProductName HAVING SUM(Quantity) > 3

--12.Find customers whose total purchase amount exceeds 100,000
select customername, sum(quantity * unitprice) as totalSpent 
from retailsales group by customername having sum(quantity * unitprice) > 100000 order by totalSpent desc

--13.Show cities where total sales amount is more than 150,000.
select city, sum(quantity * unitprice) as TotalSales
from retailsales group by city
having sum(quantity * unitprice) > 150000

--14.Display categories having more than 5 items sold in total.
select category, sum(quantity) as TotalItems
from retailsales group by category having sum(quantity) > 5;

--15.Find products that were sold more than 2 times.
select ProductName, count(*) as SaleCount
from retailsales group by ProductName having count(*) > 2;

--16.Display customers who purchased more than 5 items in total
select CustomerName, sum(quantity) as TotalItems
from retailsales group by CustomerName having sum(quantity) > 5;

--17.Show categories whose average unit price is greater than 20,000.
select Category, avg(unitprice) as AvgPrice
from retailsales group by Category having avg(unitprice) > 20000;

--18.Display cities having more than 3 sales records.
select City, count(*) as SalesCount
from retailsales
group by City
having count(*) > 3;

--19.Find products whose total sales amount exceeds 50,000.
select ProductName, sum(quantity * unitprice) as TotalSales
from retailsales
group by ProductName
having sum(quantity * unitprice) > 50000;

--20.Show customers who have made more than one purchase.
select CustomerName, count(*) as PurchaseCount
from retailsales
group by CustomerName
having count(*) > 1;

--21.Display customers who purchased products from more than one category.
select CustomerName
from retailsales
group by CustomerName
having count(distinct Category) > 1;

--22.Find products that were sold in more than one city.
select ProductName
from retailsales
group by ProductName
having count(distinct city) > 1;

--23.Display cities where more than 2 different products were sold.
select City from retailsales group by City
having count(distinct productname) > 2;

--24.Find categories having more than 2 different products sold
select Category from retailsales 
group by Category having count(distinct productname) > 2;

--25.Display customers whose average purchase amount per sale is greater than 30,000.
select CustomerName, avg(quantity * unitprice) as AvgPurchase
from retailsales
group by CustomerName
having avg(quantity * unitPrice) > 30000;

--26.Show products where average quantity per sale is greater than 2.
select ProductName, avg(quantity) as AvgQuantity
from retailsales
group by ProductName
having avg(quantity) > 2;

--27.Find customers who made purchases on more than one date.
select CustomerName
from RetailSales
group by CustomerName
having count(distinct SaleDate) > 1;

--28.Display products sold on more than 3 different days
select ProductName
from retailsales
group by ProductName
having count(distinct saledate) > 3;

--29.Show cities where customers purchased both Electronics and Furniture.
select City
from retailsales
group by City
having count(distinct category) = 2;

--30.Find customers who bought the same product more than once.
select CustomerName, ProductName
from retailsales
group by CustomerName, ProductName
having count(*) > 1;


