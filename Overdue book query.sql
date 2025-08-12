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
