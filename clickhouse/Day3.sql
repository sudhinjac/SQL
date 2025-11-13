-- ordering data
select ProductID, ProductName, ProductType, Price
from Product
order by ProductName asc

--asc is the default so you don't need to specifiy if.
select ProductID, ProductName, ProductType, Price
from Product
order by ProductName

-- ordering in descending order
select ProductID, ProductName, ProductType, Price
from Product
order by ProductName desc


--Of course you can combine ordering with filtering.
--Here we select all the 'P' product type and order by price
select ProductID, ProductName, ProductType, Price
from Product
where ProductType = 'P'
order by Price


--You can also order by more than one column
select ProductID, ProductName, ProductType, Price
from Product
order by ProductType, ProductName

--here we use desc to order type in descending order
select ProductID, ProductName, ProductType, Price
from Product
order by ProductType desc, ProductName


-- You can also sort on an expression.  Here is a crazy sort showing just that!
select ProductID, ProductName, ProductType, Price, Price * ProductID CrazySort
from Product
order by price * productID

--limit your results to the first five
select ProductID, ProductName, ProductType, Price, Price * ProductID CrazySort
from Product
order by price * productID
limit 5


--SQL Server is a bit different, here you use TOP
select top 5 ProductID, ProductName, ProductType, Price, Price * ProductID CrazySort
from Product
order by price * productID






--Want to learn more about Order By
--check out https://www.essentialsql.com/sql-order-by/

