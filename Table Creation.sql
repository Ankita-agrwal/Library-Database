-- database creation
CREATE database library_databse;
-- using created database
USE library_database;

-- Creating Tables
-- AUTHOR
CREATE TABLE AUTHORS (
  author_id INT PRIMARY KEY AUTO_INCREMENT,
  author_name VARCHAR(50) NOT NULL,
  bio VARCHAR(255)
);

-- PUBLISHER
CREATE TABLE PUBLISHER (
  publisher_id INT PRIMARY KEY AUTO_INCREMENT,
  publisher_name VARCHAR(100),
  address VARCHAR(255),
  website VARCHAR(100)
);

-- BOOKS
CREATE TABLE BOOKS (
  book_id INT PRIMARY KEY AUTO_INCREMENT,
  book_title VARCHAR(200) NOT NULL,
  publisher_id INT NOT NULL,
  isbn VARCHAR(20),
  year_published INT,
  copies_total INT,
  copies_available INT,
  FOREIGN KEY (publisher_id) REFERENCES PUBLISHER(publisher_id)
);

-- BOOK_AUTHOR (many-to-many)
CREATE TABLE BOOK_AUTHOR (
  book_id INT,
  author_id INT,
  PRIMARY KEY (book_id, author_id),
  FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),
  FOREIGN KEY (author_id) REFERENCES AUTHORS(author_id)
);

-- BOOK_GENRE
CREATE TABLE BOOK_GENRE (
  book_id INT,
  book_genre VARCHAR(50),
  PRIMARY KEY (book_id, book_genre),
  FOREIGN KEY (book_id) REFERENCES BOOKS(book_id)
);

-- BOOK_LANGUAGE
CREATE TABLE BOOK_LANGUAGE (
  book_id INT,
  book_language VARCHAR(30),
  PRIMARY KEY (book_id, book_language),
  FOREIGN KEY (book_id) REFERENCES BOOKS(book_id)
);

-- USERS
CREATE TABLE USER (
  user_id INT PRIMARY KEY AUTO_INCREMENT,
  user_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL,
  phone VARCHAR(15),
  address VARCHAR(255),
  membership_date DATE
);

-- STAFF
CREATE TABLE STAFF (
  staff_id INT PRIMARY KEY AUTO_INCREMENT,
  staff_name VARCHAR(50),
  email VARCHAR(100),
  role VARCHAR(30),
  hire_date DATE
);

-- BORROW RECORDS
CREATE TABLE BORROW_RECORDS (
  borrow_id INT PRIMARY KEY AUTO_INCREMENT,
  book_id INT NOT NULL,
  user_id INT NOT NULL,
  staff_id INT NOT NULL,
  borrow_date DATE,
  due_date DATE,
  return_date DATE,
  status ENUM('borrowed', 'returned', 'late') DEFAULT 'borrowed',
  FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),
  FOREIGN KEY (user_id) REFERENCES USER(user_id),
  FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
);

-- RESERVATIONS
CREATE TABLE RESERVATIONS (
  reservation_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  book_id INT NOT NULL,
  reservation_date DATE,
  status ENUM('active', 'cancelled', 'fulfilled') DEFAULT 'active',
  FOREIGN KEY (user_id) REFERENCES USER(user_id),
  FOREIGN KEY (book_id) REFERENCES BOOKS(book_id)
);

-- BOOK REVIEWS
CREATE TABLE BOOK_REVIEW (
  review_id INT PRIMARY KEY AUTO_INCREMENT,
  book_id INT,
  user_id INT,
  rating INT,
  review TEXT,
  review_date DATE,
  FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),
  FOREIGN KEY (user_id) REFERENCES USER(user_id)
);

-- converting database in 3NF
-- removing Foreign key constraint
ALTER TABLE reservations
DROP FOREIGN KEY reservations_ibfk_1;

ALTER TABLE book_review
DROP FOREIGN KEY book_review_ibfk_2;

-- dropping tables to remove cycle
ALTER TABLE reservations
DROP COLUMN user_id;

ALTER TABLE book_review
DROP COLUMN user_id;

-- Inserting initial data using insert function in the tables
-- Populating user table
INSERT INTO user (user_id, user_name, email, phone, address, membership_date) VALUES
(1, 'Alice Johnson', 'alice@example.com', '1112223333', '12 Elm St', '2023-01-05'),
(2, 'Bob Smith', 'bob@example.com', '4445556666', '45 Oak St', '2023-06-12'),
(3, 'Clara Davis', 'clara@example.com', '7778889999', '99 Pine St', '2024-02-20');

-- Populating staff table
INSERT INTO staff (staff_id, staff_name, email, role, hire_date) VALUES
(1, 'John Willow', 'john@library.com', 'Librarian', '2022-03-01'),
(2, 'Sophie Tank', 'sophie@library.com', 'Manager', '2021-09-15'),
(3, 'Sana Gilbert', 'Sana@library.com', 'Librarian', '2022-10-06');

-- Populating publisher table
INSERT INTO publisher (publisher_id, publisher_name, address, website) VALUES
(1, 'Penguin Books', 'New York, USA', 'https://penguin.com'),
(2, 'HarperCollins', 'London, UK', 'https://harpercollins.com');

-- Populating books table
INSERT INTO books (book_id, book_title, publisher_id, isbn, year_published, copies_total, copies_available) VALUES
(1, '1984', 1, '9780451524935', 1949, 10, 5),
(2, 'To Kill a Mockingbird', 2, '9780060935467', 1960, 8, 8),
(3, 'Brave New World', 1, '9780060850524', 1932, 6, 6);

 -- Populating authors table
 INSERT INTO authors (author_id, author_name, bio) VALUES
(1, 'George Orwell', 'British writer and journalist.'),
(2, 'Harper Lee', 'American novelist.'),
(3, 'Aldous Huxley', 'English writer and philosopher.');

-- Populating book author table
INSERT INTO book_author (book_id, author_id) VALUES
(1, 1), -- 1984 by Orwell
(2, 2), -- To Kill a Mockingbird by Lee
(3, 3); -- Brave New World by Huxley

-- Populating book genre table
INSERT INTO book_genre (book_id, book_genre) VALUES
(1, 'Dystopian'),
(2, 'Classic'),
(3, 'Science Fiction');

-- Populating book language table
INSERT INTO book_language (book_id, book_language) VALUES
(1, 'English'),
(1, 'French'),
(2, 'English'),
(2, 'Hindi'),
(2, 'Spanish'),
(3, 'English');

-- Populating borrow records table
INSERT INTO borrow_records (borrow_id, book_id, user_id, staff_id, borrow_date, due_date, return_date, status) VALUES
(101, 1, 1, 1, '2025-04-13', '2025-04-28', NULL, 'Borrowed'),
(102, 2, 2, 2, '2025-03-01', '2025-03-15', '2024-05-14', 'Returned');

-- Populating reservations table
INSERT INTO reservations (reservation_id, book_id, reservation_date, status) VALUES
(1001, 3, '2025-04-25', 'Active'),
(1002, 2, '2025-04-15', 'Cancelled');

-- Populating book review table
INSERT INTO book_review (review_id, book_id, rating, review, review_date) VALUES
(1, 1, 5, 'Amazing book!', '2025-04-02'),
(2, 2, 4, 'A timeless classic.', '2025-04-05');

-- testing database by performing different queries
-- QUERY 1: data retrieval
SELECT * FROM Books;

-- QUERY 2: updating return date and status when a user returns a book, a data manipulation technique
UPDATE borrow_records
SET return_date = '2025-04-16', status = 'Returned'
WHERE borrow_id = 101;
select * from borrow_records;

-- performing join on two tables and retrieving combined data
-- QUERY 3: list of users who have submitted reviews
SELECT DISTINCT u.user_name, b.book_title, br.rating, br.review
FROM book_review br
JOIN books b ON br.book_id = b.book_id
JOIN borrow_records brd ON br.book_id = brd.book_id
JOIN user u ON brd.user_id = u.user_id;

-- QUERY 4: showing books along with their author and genre
SELECT b.book_title, a.author_name, g.book_genre
FROM books b
JOIN book_author ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
JOIN book_genre g ON b.book_id = g.book_id;

-- QUERY 5: performing aggregation to find average rating per book out of 5
SELECT b.book_title, AVG(br.rating) AS average_rating
FROM book_review br
JOIN books b ON br.book_id = b.book_id
GROUP BY b.book_title;

-- QUERY 6
-- Overdue borrow record (before 2025-04-16)
INSERT INTO borrow_records (borrow_id, book_id, user_id, staff_id, borrow_date, due_date, return_date, status)
VALUES 
(103, 3, 3, 2, '2025-03-15', '2025-04-10', NULL, 'Borrowed'),
(104, 2, 1, 1, '2025-03-20', '2025-04-12', NULL, 'Borrowed');
-- finding overdue books as per users
SELECT br.borrow_id, u.user_name, b.book_title, br.due_date
FROM borrow_records br
JOIN user u ON br.user_id = u.user_id
JOIN books b ON br.book_id = b.book_id
WHERE br.status = 'Borrowed' AND br.due_date < current_date();

-- QUERY 7: available book query
SELECT book_id, book_title, copies_available
FROM books
WHERE copies_available > 0;