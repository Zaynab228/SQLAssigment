----------- assigment 4---------------
-------------task1---------------------
--1.1
create view vw_UnshippedOrders as
select  o.OrderID, c.CompanyName,OrderDate,s.CompanyName as ShippingCompany
from Customers c join Orders o
on c.CustomerID=o.CustomerID
join Shippers s on  s.ShipperID=o.ShipVia
where ShippedDate is null

go
select * from vw_UnshippedOrders
----
--1.2
select * from vw_UnshippedOrders
order by OrderDate desc
------------------------task2----------------
go
create or alter function fn_CalculateNetLineTotal 
(
@Quantity SMALLINT,
@UnitPrice MONEY,
@Discount REAL
)
returns MONEY
as 
begin
return @Quantity*@UnitPrice*(1- @Discount)
end
go
select dbo.fn_CalculateNetLineTotal (100,5,.1)
go
--2.2 
select productID,orderID, dbo.fn_CalculateNetLineTotal (Quantity, UnitPrice,  Discount) as NetLineTotal from master.dbo.[Order Details]
go
---------------------task3-----------------------
-------------3.1--------------------
CREATE or alter Procedure sp_InsertNewEmployee 
@FirstName NVARCHAR(10), 
@LastName NVARCHAR(20),
@Title NVARCHAR(30), 
@BirthDate DATETIME
as
begin
if @BirthDate < getDate()
begin
   print 'valid'
end
else
begin
   print  'Invalid Birth Date: Cannot be in the future' 
   return
end
insert into Employees (FirstName,LastName,Title,BirthDate)
values (@FirstName ,@LastName,@Title, @BirthDate)
end
EXEC sp_InsertNewEmployee @FirstName='John',@LastName='Doe',@Title='Sales Representative',@BirthDate='1990-01-01'