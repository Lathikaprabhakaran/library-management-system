-- LIBRARY MANAGEMENT SYSTEM --

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;
show tables;

-- 2. Create Tables

-- Book Table
CREATE TABLE IF NOT EXISTS Book (
    Book_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255) NOT NULL,
    Publisher VARCHAR(255),
    ISBN VARCHAR(20),
    Copies_Available INT DEFAULT 1
);

-- Member Table
CREATE TABLE IF NOT EXISTS Member (
    Member_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Email VARCHAR(255),
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

-- Librarian Table
CREATE TABLE IF NOT EXISTS Librarian (
    Librarian_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Email VARCHAR(255),
    Phone VARCHAR(20)
);

-- Borrow Table (Many-to-Many relationship)
CREATE TABLE IF NOT EXISTS Borrow (
    Borrow_ID INT AUTO_INCREMENT PRIMARY KEY,
    Member_ID INT,
    Book_ID INT,
    Borrow_Date DATE,
    Return_Date DATE,
    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    FOREIGN KEY (Book_ID) REFERENCES Book(Book_ID)
);

-- 3. Insert Sample Data

-- Books
INSERT INTO Book (Title, Author, Publisher, ISBN, Copies_Available) VALUES
('The Alchemist', 'Paulo Coelho', 'HarperCollins', '9780061122415', 5),
('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Bloomsbury', '9780747532699', 10),
('Clean Code', 'Robert C. Martin', 'Prentice Hall', '9780132350884', 3);

-- Members
INSERT INTO Member (Name, Email, Phone, Address) VALUES
('Lathika P', 'lathika@example.com', '9876543210', 'Chennai, Tamil Nadu'),
('Ravi K', 'ravi@example.com', '9876543211', 'Bangalore, Karnataka');

-- Librarians
INSERT INTO Librarian (Name, Email, Phone) VALUES
('Anita S', 'anita@example.com', '9876543212'),
('Rahul M', 'rahul@example.com', '9876543213');

-- Borrow Records
INSERT INTO Borrow (Member_ID, Book_ID, Borrow_Date, Return_Date) VALUES
(1, 1, '2025-09-20', '2025-09-27'),
(2, 2, '2025-09-21', '2025-09-28');

-- 4. Queries - 10 Useful Queries

-- 1) Show all books
SELECT * FROM Book;

-- 2) Show all members
SELECT * FROM Member;

-- 3) Show all librarians
SELECT * FROM Librarian;

-- 4) Show all borrow records with member and book details
SELECT Borrow.Borrow_ID, Member.Name AS Member_Name, Book.Title AS Book_Title,
       Borrow.Borrow_Date, Borrow.Return_Date
FROM Borrow
JOIN Member ON Borrow.Member_ID = Member.Member_ID
JOIN Book ON Borrow.Book_ID = Book.Book_ID;

-- 5) Show books available for borrowing
SELECT * FROM Book WHERE Copies_Available > 0;

-- 6) Count of books borrowed by each member
SELECT Member.Name, COUNT(Borrow.Book_ID) AS Books_Borrowed
FROM Member
LEFT JOIN Borrow ON Member.Member_ID = Borrow.Member_ID
GROUP BY Member.Member_ID;

-- 7) List books by a particular author
SELECT * FROM Book WHERE Author = 'J.K. Rowling';

-- 8) List members who have borrowed a specific book
SELECT Member.Name, Member.Email, Borrow.Borrow_Date, Borrow.Return_Date
FROM Borrow
JOIN Member ON Borrow.Member_ID = Member.Member_ID
JOIN Book ON Borrow.Book_ID = Book.Book_ID
WHERE Book.Title = 'The Alchemist';

-- 9) Show books borrowed but not yet returned
SELECT Borrow.Borrow_ID, Member.Name AS Member_Name, Book.Title AS Book_Title, Borrow.Borrow_Date
FROM Borrow
JOIN Member ON Borrow.Member_ID = Member.Member_ID
JOIN Book ON Borrow.Book_ID = Book.Book_ID
WHERE Borrow.Return_Date > CURDATE();

-- 10) Total number of copies of each book
SELECT Title, SUM(Copies_Available) AS Total_Copies
FROM Book
GROUP BY Book_ID;
