--Filtering Data
select ProductID, ProductName, ProductType, Price
from Product

--How to find all ProductType = 'P'
select ProductID, ProductName, ProductType, Price
from Product
where ProductType = 'P' -- Pizza

--How about ProductType P or I?
select ProductID, ProductName, ProductType, Price
from Product
where ProductType = 'P' or ProductType = 'I'

-- you can use IN as a shortcut.
select ProductID, ProductName, ProductType, Price
from Product
where ProductType in ('P', 'I')

-- adding not...
select ProductID, ProductName, ProductType, Price
from Product
where ProductType <> 'P' -- Pizza

select ProductID, ProductName, ProductType, Price
from Product
where not (ProductType = 'P' or ProductType = 'I')


select ProductID, ProductName, ProductType, Price
from Product
where ProductType not in ('P','I')


--comparisons
select ProductID, ProductName, ProductType, Price
from Product
where price > 5.00

select ProductID, ProductName, ProductType, Price
from Product
where price >= 5.00 and price <= 11.00

--shortcut use between!
select ProductID, ProductName, ProductType, Price
from Product
where price between 5.00 and 11.00

--you can use other comparisons as well...
-- > greater than
-- < less than
-- <> not equal
-- >= greater than or equal to
-- <= less than or equal to

--partial searches using like.
select ProductID, ProductName, ProductType, Price
from Product
where ProductName like '%Pizza%' -- all products with Pizza in the name (PostgreSQL is case sensitive)

-- you can learn more about like here:  https://www.essentialsql.com/sql-where-like/

--Pizzas whos price is greater than 12.00
select ProductID, ProductName, ProductType, Price
from Product
where ProductName like '%Pizza%' and Price > 12.00



