-- 🔹 Subquery Examples


-- 1. Scalar Subquery (in SELECT)
-- Find each book and how many times it was borrowed
SELECT 
    b.title,
    (SELECT COUNT(*) 
     FROM borrow br 
     WHERE br.book_id = b.book_id) AS borrow_count
FROM books b;

-- 2. Subquery with IN (in WHERE)
-- Find members who borrowed books published after 2015
SELECT name
FROM members
WHERE member_id IN (
    SELECT member_id
    FROM borrow
    WHERE book_id IN (
        SELECT book_id FROM books WHERE published_year > 2015
    )
);

-- 3. Correlated Subquery
-- Find books that were borrowed more than once
SELECT title
FROM books b
WHERE (
    SELECT COUNT(*)
    FROM borrow br
    WHERE br.book_id = b.book_id
) > 1;

-- 4. EXISTS Subquery
-- Find members who borrowed at least one book
SELECT name
FROM members m
WHERE EXISTS (
    SELECT 1 FROM borrow br WHERE br.member_id = m.member_id
);

-- 5. Derived Table (Subquery in FROM)
-- Find top 3 most borrowed books
SELECT title, borrow_count
FROM (
    SELECT b.title, COUNT(br.borrow_id) AS borrow_count
    FROM books b
    JOIN borrow br ON b.book_id = br.book_id
    GROUP BY b.title
) AS borrow_summary
ORDER BY borrow_count DESC
LIMIT 3;
