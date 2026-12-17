  ----------------assgiment3------------------------------------------
 ------------task1-----------------
 --1.1 get all gustomer who didnot have any order
select C.CustomerID ,C.CompanyName ,O.OrderID from Customers C left join Orders O
on O.CustomerID=C.CustomerID
where o.OrderID is null
--1.2 get city from empoyee and customer as CityList
select City from Customers
union 
select City from Employees
--1.3--------------------------------
select e.Firstname+' '+e.LastName as EmployeeName , m.Firstname+' '+m.LastName as MangerName 
from Employees e join Employees m
on m.ReportsTo=e.EmployeeID
 -----------task2----------------
--2.1
select productId, ProductName ,unitPrice from Products
where unitPrice >=(select avg(unitPrice) from products)
---2.2
--sol*1
select c.customerId , c.CompanyName, max(o.orderdate)
from customers c left join  Orders o
on c.CustomerID=o.CustomerID
group by  c.customerId , c.CompanyName ------91
--sol*2
select c.customerID,c.CompanyName,
(select max(o.OrderDate) from Orders o where 
o.customerID=c.customerID) as latestDate
from customers c   --91 row
--------task3------------
--3.1
with CategoryAverages as(
select categoryID, avg(unitPrice) AvgCategoryPrice from products
group by categoryID
)
select p.ProductName,p.UnitPrice, c.CategoryName ,CA.AvgCategoryPrice
from products p join Categories c 
on p.CategoryID =c.CategoryID
join CategoryAverages CA
on c.CategoryID=CA.categoryID
--3.2
with CategoryAverages as(
select categoryID, avg(unitPrice) AvgCategoryPrice from products
group by categoryID
)
select p.ProductName,p.UnitPrice , c.CategoryName ,CA.AvgCategoryPrice ,(p.UnitPrice - CA.AvgCategoryPrice) as PriceDifference
from products p join Categories c 
on p.CategoryID =c.CategoryID
join CategoryAverages CA
on c.CategoryID=CA.categoryID