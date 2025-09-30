# Task-6-Subqueries-and-Nested-Queries
Use subqueries in SELECT, WHERE, and FROM with nested logic

## 📌 Objective
Practice using scalar, correlated, IN, EXISTS, and derived table subqueries in SQL.

## 📂 Database
Library Management System with 3 tables:
- Books
- Members
- Borrow

## 🔑 Queries
1. Scalar Subquery → Find borrow count for each book  
2. IN Subquery → Find members who borrowed books after 2015  
3. Correlated Subquery → Find books borrowed more than once  
4. EXISTS → Find members who borrowed at least one book  
5. Derived Table → Find top 3 most borrowed books  

## 🛠 Tools
- VS Code

## Interview Questions & Answers

1. What is a subquery?
- A subquery is a query written inside another SQL statement.
    - It can be placed inside SELECT, WHERE, or FROM.
    - It is used to return data that will be used by the main query.

👉 Example:
        SELECT name 
        FROM members
        WHERE member_id IN (SELECT member_id FROM borrow);

2. Difference between subquery and join?
- Join → Combines rows from two or more tables based on a relationship.
- Subquery → Uses the result of one query inside another.

👉 Rule of thumb:
- Use JOIN when you need columns from multiple tables.
- Use SUBQUERY when you need filtered values or calculations.

3. What is a correlated subquery?
- A subquery that runs once for every row of the outer query.
- It depends on values from the outer query.

👉 Example:
        SELECT title
        FROM books b
        WHERE (SELECT COUNT(*) FROM borrow br WHERE br.book_id = b.book_id) > 1;

4. Can subqueries return multiple rows?
- Yes, If used with IN, EXISTS, or in FROM, they can return multiple rows.
- If used in a place that expects a single value (like = in WHERE), then it must return only one row.

5. How does EXISTS work?
- EXISTS checks if a subquery returns at least one row.
- It returns TRUE if rows exist, otherwise FALSE.

👉 Example:
        SELECT name FROM members m
        WHERE EXISTS (SELECT 1 FROM borrow br WHERE br.member_id = m.member_id);

6. How is performance affected by subqueries?
- Subqueries can be slower than joins, especially correlated subqueries, because they run repeatedly.
- Modern SQL optimizers often convert subqueries into joins internally.
- Best practice: Use joins when possible for better performance.

7. What is a scalar subquery?
- A subquery that returns exactly one value (single row, single column).

👉 Example:
        SELECT title, (SELECT COUNT(*) FROM borrow br WHERE br.book_id = b.book_id) AS borrow_count
        FROM books b;

8. Where can we use subqueries?
- In SELECT (to compute values)
- In WHERE (to filter rows)
- In FROM (as derived tables)
- In HAVING, INSERT, UPDATE, DELETE statements

9. Can a subquery be in FROM clause?
- Yes, When a subquery is in FROM, it acts like a derived table (temporary table).

👉 Example:
        SELECT title, borrow_count
FROM (
    SELECT b.title, COUNT(br.borrow_id) AS borrow_count
    FROM books b
    JOIN borrow br ON b.book_id = br.book_id
    GROUP BY b.title
) AS borrow_summary;

10. What is a derived table?
- A derived table is the result of a subquery in the FROM clause.
- It behaves like a temporary table only for that query.
- Must have an alias.