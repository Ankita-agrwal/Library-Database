-- QUERY 3: list of users who have submitted reviews
SELECT DISTINCT u.user_name, b.book_title, br.rating, br.review
FROM book_review br
JOIN books b ON br.book_id = b.book_id
JOIN borrow_records brd ON br.book_id = brd.book_id
JOIN user u ON brd.user_id = u.user_id;
