SELECT* FROM books

SELECT * FROM books WHERE genre='Classic'

Select * FROM books WHERE author='Harper Lee'

SELECT * FROM books WHERE published_year>1950

SELECT * FROM loans

SELECT b.title,l.issue_date,l.return_date,
DATEDIFF(l.issue_date,l.return_date) AS days_return
FROM books b
JOIN loans l ON b.book_id=l.book_id
WHERE DATEDIFF(l.issue_date,l.return_date)<12

SELECT * FROM members
SELECT b.title,l.issue_date,l.due_date
FROM books b
JOIN loans l ON b.book_id=l.book_id
WHERE l.return_date IS not null

SELECT 
    books.title,
    loans.issue_date,
    loans.due_date
FROM books
JOIN loans ON books.book_id = loans.book_id
WHERE loans.return_date IS NULL;

SELECT SUM(copies_available) AS total_borrow_book FROM books

SELECT m.name,count(*) AS books_borrowed
FROM loans l
JOIN members m ON m.member_id=l.member_id
GROUP BY m.name

SELECT * FROM members WHERE YEAR(join_date)='2025'

SELECT b.title,count(*) AS borrow_count
FROM loans l
JOIN books b ON l.book_id=b.book_id
GROUP BY b.title
ORDER BY borrow_count DESC
LIMIT 1

SELECT genre,AVG(copies_available) AS avg_copies
	FROM books
    GROUP BY genre
    
 SELECT * FROM books   
 
UPDATE books
SET title = 'Amma dairilo konni pagilu',author='Ravi manthri',genre='Emotional',published_year='2024',copies_available='0'
WHERE book_id = 1;

UPDATE members
SET name='manu',email='manu@gmail.com'
WHERE member_id=3

INSERT INTO members(member_id,name,email,phone,address,join_date) VALUES
(4,'kumari','kumari12@gmail.com','8747767628','1-23 sai nagar Hyderabad,India','2024-06-14');

DELETE FROM members
WHERE member_id = 3;

SELECT * FROM books
