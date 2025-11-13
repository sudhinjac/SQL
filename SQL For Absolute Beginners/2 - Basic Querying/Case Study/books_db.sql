/* This script creates some sample data for the B&B bookstore.
It creates 2 main tables:
- books
- authors
*/

create database books_and_books;

create table books_and_books.books (
	BookID int NOT NULL AUTO_INCREMENT PRIMARY KEY,
    BookName varchar(255) NOT NULL,
    AuthorFirstName varchar(100),
    AuthorLastName varchar(100),
    ReleaseYear INT,
    NumberPages INT
);

create table books_and_books.authors (
	AuthorID int NOT NULL AUTO_INCREMENT PRIMARY KEY,
    AuthorFirstName varchar(100),
    AuthorLastName varchar(100)
);

insert into books_and_books.books (
	BookName, AuthorFirstName, AuthorLastName, ReleaseYear, NumberPages
) values  
	('Sapiens', 'Yuval', 'Harari', 2011,459),
	('To Kill a MockingBird', 'Harper', 'Lee', 1960, 281),
	('Moby Dick', 'Herman', 'Melville', 1851, 635),
	('1984', 'George', 'Orwell', 1949, 328),
	('Brave New World', 'Aldous', 'Huxley', 1932, 311),
	('Dune', 'Frank', 'Herbert', 1965, 412),
	('The Black Swan', 'Nassim', 'Taleb', 2007, 400),
	('The Shining', 'Stephen', 'King', 1977, 447),
	('Under the Dome', 'Stephen', 'King', 2009, 1074);

