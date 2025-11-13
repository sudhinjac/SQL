--Here is a query to get the overall average price.
select Avg(Price) from Product

--and here is a query to display that in our detail query
select ProductID,
    ProductName,
    ProductType, Price,
    8.013636 AvgPrice
from Product

--but that seems silly, as the average price will most likely change.
--how can we protect ourselves from this?
--can we embed the query?  Sure can!  it is called a sub query.

--A sub query is just a query inside another...

select ProductID,
    ProductName,
    ProductType, Price,
    (select Avg(Price) from Product) AvgPrice
from Product


--error
select * from employeehistory
select ProductID,
    ProductName,
    ProductType, Price,
    (select Price from Product) AvgPrice
from Product


--error?
select * from employeehistory
select ProductID,
    ProductName,
    ProductType, Price,
    (select avg(Price), count(price) from Product) AvgPrice
from Product



-- select price and overall product average.
select ProductID,
    ProductName,
    ProductType, Price,
    Price - (select Avg(Price) from Product) PriceDifference
from Product