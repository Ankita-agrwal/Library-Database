-- QUERY 5: performing aggregation to find average rating per book out of 5
SELECT b.book_title, AVG(br.rating) AS average_rating
FROM book_review br
JOIN books b ON br.book_id = b.book_id
GROUP BY b.book_title;
