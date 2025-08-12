USE library_database;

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

ALTER TABLE reservations
DROP FOREIGN KEY reservations_ibfk_1;

ALTER TABLE reservations
DROP COLUMN user_id;

ALTER TABLE book_review
DROP FOREIGN KEY book_review_ibfk_2;

ALTER TABLE book_review
DROP COLUMN user_id;
