
-- Task_O1 : Write DDL statements to create all tables listed above with their specified constraints.


create table Author(
AuthorID int ,
AuthorName varchar(100) not null,
DateOfBirth date,
primary key(AuthorID)
);

create table Publisher(
PublisherID int,
PublisherName varchar(100) not null,
AddressOfPublisher varchar(100),
primary key(PublisherID)
);

create table Book(
BookID int,
Title varchar(200) not null,
AuthorID int,
PublisherID int,
Price decimal(6,2) default 0,
Genre varchar(500),
ISBN char(13) unique,
primary key(BookID),
Foreign key (AuthorID) references Author(AuthorID),
Foreign key (PublisherID) references Publisher(PublisherID)
);



create table Borrower(
BorrowerID int,
BorrowerName varchar(100) not null,
Email varchar(100) unique,
Phone char(10),
primary key(BorrowerID)
);

create table Loan(
 LoanId int,
 BookID int,
 BorrowerID int,
 LoanDate date default getdate(),
 ReturnDate date ,
 Foreign key (BookID) references Book(BookID),
 Foreign key (BorrowerID) references Borrower(BorrowerID),
);


-- Task_02 : Alter the Borrowers table to enforce that BorrowerName cannot be NULL.



--alter table Borrower
--alter column BorrowerName varchar(100) not NULL;


-- Task_03 :Alter the Books table to enforce uniqueness on the ISBN column.


--alter table Book
--add unique(ISBN);

-- Task_04 : Alter the Books table to add a CHECK constraint ensuring Price > 0

--alter table Book
--add check(Price>0);

-- Task_05 : Insert three sample records into the Authors table.


--insert into Author (AuthorID, AuthorName, DateOfBirth)
--values
--(1, 'Jane Austen', '1775-12-16'),
--(2, 'Mark Twain', '1835-11-30'),
--(3, 'J.K. Rowling', '1965-07-31');


 -- Task 06 : Insert two sample records into the Publishers table.

-- INSERT INTO Publisher (PublisherID, PublisherName, AddressOfPublisher)
--VALUES
--(1, 'Penguin Random House', '1745 Broadway, New York, NY'),
--(2, 'HarperCollins', '195 Broadway, New York, NY');

-- Task_07 : Insert five sample records into the Books table, ensuring each reference existing authors and publishers.


--INSERT INTO Book (BookID, Title, AuthorID, PublisherID, Price, Genre, ISBN)
--VALUES
--(1, 'Pride and Prejudice', 1, 1, 12.99, 'Classic Romance', '9780141439518'),
--(2, 'Adventures of Huckleberry Finn', 2, 2, 10.50, 'Adventure Fiction', '9780486280615'),
--(3, 'Harry Potter and the Sorcerer''s Stone', 3, 1, 20.00, 'Fantasy', '9780439554930'),
--(4, 'Emma', 1, 2, 11.25, 'Classic Romance', '9780141192475'),
--(5, 'Harry Potter and the Chamber of Secrets', 3, 1, 21.50, 'Fantasy', '9780439064873');


-- Task_08 : Insert two sample records into the Borrowers table.

--INSERT INTO Borrower (BorrowerID, BorrowerName, Email, Phone)
--VALUES
--(1, 'Alice Johnson', 'alice.johnson@example.com', '5551234567'),
--(2, 'Bob Smith', 'bob.smith@example.com', '5559876543');


-- Task_09 : Insert three sample records into the Loans table, with at least one record having ReturnDate = NULL.


--INSERT INTO Loan (LoanId, BookID, BorrowerID, LoanDate, ReturnDate)
--VALUES
--(1, 1, 1, '2025-07-15', '2025-07-25'),  
--(2, 3, 2, '2025-08-01', NULL),          
--(3, 5, 1, '2025-07-20', '2025-08-05'); 


-- Task_10 : Retrieve all books with a price greater than 20.

--select * 
--from Book
--where Price>0 ;

-- Task_11 : Retrieve the title of each book currently on loan and the name of the borrower.

--select br.BorrowerName,b.Title
--from ((Loan l
--inner join Borrower br on l.BookID=br.BorrowerID)
--inner join Book b on L.BookID=b.BookID);

-- Task_12 : Count the number of books written by each author; display only authors with more than two books.

--select a.AuthorName, count(b.BookID) BookCount
--from Author a
--inner join Book b on a.AuthorID = b.AuthorID
--group by a.AuthorName
--having count(b.BookID) > 2;

-- Task_13 : List every book alongside its current borrower’s name, showing NULL for books not on loan.

--select b.title, br.borrowername
--from book b
--left join loan l on b.bookid = l.bookid
--and l.returndate is null
--left join borrower br on l.borrowerid = br.borrowerid;


-- Task_14 List every publisher alongside any books they publish, showing NULL where there is no match.

--select p.publishername, b.title
--from book b
--right join publisher p  on b.publisherid = p.publisherid;

-- Task_15 List all unique genres found in the Books table.

--select distinct genre
--from book;

-- Task_16 Retrieve all books with titles starting with “The” or containing “SQL”.

--select *
--from book
--where title like 'The%' 
--or title like '%SQL%';

-- Task_17 Retrieve the five most recent loan records, ordered by LoanDate descending.

--select top 5 *
--from Loan
--order by Loan.LoanDate desc;

-- Task_18 Update the Loans table to set the ReturnDate to the current date for a specific LoanID of your choice.


--update Loan
--set ReturnDate = getdate()
--where LoanId = 1;

-- Task_19  Increase the price of all books published before January 1, 2010 by 10%.


--update Book
--set Price = price * 1.10
--where BookID in (
--    select BookID
--    from Loan
--    where LoanDate < '2010-01-01'
--);


-- Task_20 : Delete all borrowers who have never made a loan.

--delete from borrower
--where borrowerid not in (
--    select distinct borrowerid
--    from loan
--);



-- Task_21 : Delete all books priced less than 5.

--delete from Book
--where Price<5;

-- Task_22 : Remove the Address column from the Publishers table.

--alter table publisher
--drop column addressofpublisher;

-- Task_23 : Drop the entire Loans table.

--drop table Loan;

-- Task-24 : Insert a new loan record without specifying LoanDate so that the default value is used.

--insert into loan (loanid, bookid, borrowerid, returndate)
--values (4, 2, 1, null);

-- Task_25 : Create a new table named BookCategories with columns BookID and Category; use a composite primary key (BookID, Category) and a foreign key referencing Books.

create table BookCategories (
    bookid int,
    category varchar(100),
    primary key (bookid, category),
    foreign key (bookid) references book(bookid)
);


-- Task 26 : For each borrower, count how many loans they have made and order the results by that count descending.


--select br.borrowername, count(l.loanid) loancount
--from borrower br
--join loan l on br.borrowerid = l.borrowerid
--group by br.borrowername
--order by loancount desc;

-- Task 27 : Update any book records with a NULL genre to set the genre to “Unknown”.

--update book
--set genre = 'Unknown'
--where genre is null;


-- Task 28 : Delete all loan records where LoanDate is more than one year old.

--delete from loan
--where loandate < dateadd(year, -1, getdate());

-- Task_29 : Given a table LoanInfo(LoanID, BookTitle, BorrowerName, BorrowerAddress, LoanDate): identify violations of 1NF, 2NF, and 3NF, then decompose it into tables that satisfy 3NF with appropriate keys.

-- 1NF violation:.
--   Possible multivalued attributes if BookTitle stores multiple titles for one LoanID.
--   To fix: ensure atomic values, one book per row, one address per row.

-- 2NF violation:
--   Table likely uses LoanID + BookTitle as a composite key (if multiple books per loan).
--   Non-key attributes like BorrowerName and BorrowerAddress depend only on LoanID, 
--   not on the whole composite key. This creates partial dependency.

-- 3NF violation:
--   BorrowerAddress depends on BorrowerName, not directly on the key (transitive dependency).
--   This creates redundancy if the same borrower has multiple loans.

-- Decomposition to 3NF:

-- Loan(LoanID, BorrowerID, LoanDate)
--   PK: LoanID
--   FK: BorrowerID references Borrower(BorrowerID)

-- Borrower(BorrowerID, BorrowerName, BorrowerAddress)
--   PK: BorrowerID

-- LoanBooks(LoanID, BookID)
--   PK: (LoanID, BookID)
--   FK: LoanID references Loan(LoanID)
--   FK: BookID references Book(BookID)

-- Book(BookID, BookTitle)
--   PK: BookID
