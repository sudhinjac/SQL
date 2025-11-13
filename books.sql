select * from books_and_books.books where ReleaseYear > 2000;
use books_and_books;

select * from books where ReleaseYear > 2000;

select BookName from books_and_books.books where AuthorFirstName='Stephen';

select AuthorFirstName,avg(NumberPages) as mean_pages from books_and_books.books group by AuthorFirstName;

select AuthorFirstName,avg(NumberPages) as mean_pages from books_and_books.books 
group by AuthorFirstName having mean_pages>600;

select AuthorFirstName,AuthorLastName,count(BookName) as count_books from books_and_books.books
group by 1,2 having count_books > 1;

select *,concat(AuthorFirstName,' ',AuthorLastName)  FullName from books_and_books.books;

select NumberPages/10 nb_pages_div10 from books_and_books.books;


