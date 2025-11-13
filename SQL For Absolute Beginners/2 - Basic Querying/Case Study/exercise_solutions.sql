# Exercise 2 
select * 
from books_and_books.books
where ReleaseYear > 2000;

# Exercise 3
select BookName 
from books_and_books.books
where AuthorFirstName = 'Stephen';

# Exercise 4
select AuthorFirstName, avg(NumberPages) as mean_pages
from books_and_books.books
group by AuthorFirstName;

# Exercise 5
select AuthorFirstName, avg(NumberPages) as mean_pages
from books_and_books.books
group by AuthorFirstName
having mean_pages > 600;

# Exercise 6
select * 
from books_and_books.books
order by NumberPages desc;

# Exercise 7
select AuthorFirstName, AuthorLastName, count(*) as count_books
from books_and_books.books
group by AuthorFirstName, AuthorLastName
having count_books > 1;

# Exercise 8
select *, concat(AuthorFirstName, ' ',AuthorLastName) as FullName
from books_and_books.books;

# Exercise 9
select NumberPages/10 as nb_pages_div
from books_and_books.books;