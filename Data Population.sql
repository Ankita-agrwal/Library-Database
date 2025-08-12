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




