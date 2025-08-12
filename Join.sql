-- QUERY 4: showing books along with their author and genre
SELECT b.book_title, a.author_name, g.book_genre
FROM books b
JOIN book_author ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
JOIN book_genre g ON b.book_id = g.book_id;
