-- QUERY 2: updating return date and status when a user returns a book, a data manipulation technique
UPDATE borrow_records
SET return_date = '2025-04-16', status = 'Returned'
WHERE borrow_id = 101;
 
 select * from borrow_records;