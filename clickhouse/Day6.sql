/*In relational databases you have many tables.
So how do we combine data from two tables?
We can use an inner join
*/

--consider Employee and EmployeeHistory
select * from Employee;
select * from EmployeeHistory

--If I wan't to know when a person started working or stopped, I have to look up their ID
--from the employee table in the employee history table...

--I can also do this using SQL using an Inner Join clause.
--Here is the query
select Employee.EmployeeID, Employee.FirstName, Employee.LastName,
    EmployeeHistory.StartDate, EmployeeHistory.TerminationDate
from Employee
    inner join EmployeeHistory on Employee.EmployeeID = EmployeeHistory.EmployeeID

--I can make this easier to ready by using aliases
select e.EmployeeID, e.FirstName, e.LastName,
    h.StartDate, h.TerminationDate
from Employee e
    inner join EmployeeHistory h on e.EmployeeID = h.EmployeeID

--you can even sort by column in both tables.
--I can make this easier to ready by using aliases
select e.EmployeeID, e.FirstName, e.LastName,
    h.StartDate, h.TerminationDate
from Employee e
    inner join EmployeeHistory h on e.EmployeeID = h.EmployeeID
order by h.StartDate, e.LastName

--and we can even all where clauses
select e.EmployeeID, e.FirstName, e.LastName,
    h.StartDate, h.TerminationDate
from Employee e
    inner join EmployeeHistory h on e.EmployeeID = h.EmployeeID
where e.LastName like 'S%'
order by h.StartDate, e.LastName


--you can join more than two tables... lets find the store as well.  Recall that EmployeeHistory has ShopID.
select * from EmployeeHistory


--here is the query
select s.ShopName, e.EmployeeID, e.FirstName, e.LastName,
    h.StartDate, h.TerminationDate
from Employee e
    inner join EmployeeHistory h on e.EmployeeID = h.EmployeeID
    inner join Shop s on h.ShopID = s.ShopID
order by s.ShopName, e.LastName

--finally to show how to use with aggregrates, let show group by with a join
--how many current employees, past or present at each store?
select s.ShopName, count(1)
from Shop s
    inner join EmployeeHistory h on s.ShopID = h.ShopID
group by s.ShopName


