-- QUERY 7: available book query
SELECT book_id, book_title, copies_available
FROM books
WHERE copies_available > 0;
