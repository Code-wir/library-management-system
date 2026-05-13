-- Catalog analytics for the Library Management System.
-- Run after schema.sql and seed.sql.

USE library_management;

-- 1. Available vs borrowed copies by title.
SELECT
    b.title,
    g.genre_name,
    COUNT(bc.copy_id) AS total_copies,
    SUM(bc.status = 'available') AS available_copies,
    SUM(bc.status = 'on_loan') AS borrowed_copies,
    SUM(bc.status IN ('maintenance', 'lost')) AS unavailable_copies
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
JOIN book_copies bc ON bc.book_id = b.book_id
GROUP BY b.book_id, b.title, g.genre_name
ORDER BY borrowed_copies DESC, available_copies ASC, b.title;

-- 2. Most borrowed books, including author and genre.
SELECT
    b.title,
    GROUP_CONCAT(CONCAT(a.first_name, ' ', a.last_name) ORDER BY ba.author_order SEPARATOR ', ') AS authors,
    g.genre_name,
    COUNT(l.loan_id) AS total_loans
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
JOIN book_authors ba ON ba.book_id = b.book_id
JOIN authors a ON a.author_id = ba.author_id
LEFT JOIN book_copies bc ON bc.book_id = b.book_id
LEFT JOIN loans l ON l.copy_id = bc.copy_id
GROUP BY b.book_id, b.title, g.genre_name
ORDER BY total_loans DESC, b.title
LIMIT 10;

-- 3. Most active members by completed and current loans.
SELECT
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.membership_status,
    COUNT(l.loan_id) AS total_loans,
    SUM(l.status = 'open') AS current_loans,
    COALESCE(SUM(r.late_fee), 0.00) AS total_late_fees
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
LEFT JOIN returns r ON r.loan_id = l.loan_id
GROUP BY m.member_id, member_name, m.membership_status
ORDER BY total_loans DESC, total_late_fees DESC;

-- 4. Popular genres by loan count and average return delay.
SELECT
    g.genre_name,
    COUNT(DISTINCT b.book_id) AS titles_in_catalog,
    COUNT(l.loan_id) AS total_loans,
    ROUND(AVG(CASE
        WHEN r.returned_on IS NOT NULL THEN DATEDIFF(r.returned_on, l.due_on)
    END), 1) AS avg_days_after_due
FROM genres g
LEFT JOIN books b ON b.genre_id = g.genre_id
LEFT JOIN book_copies bc ON bc.book_id = b.book_id
LEFT JOIN loans l ON l.copy_id = bc.copy_id
LEFT JOIN returns r ON r.loan_id = l.loan_id
GROUP BY g.genre_id, g.genre_name
ORDER BY total_loans DESC, titles_in_catalog DESC;

-- 5. Popular authors by borrowing activity.
SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS author_name,
    a.country,
    COUNT(DISTINCT b.book_id) AS catalog_titles,
    COUNT(l.loan_id) AS total_loans
FROM authors a
JOIN book_authors ba ON ba.author_id = a.author_id
JOIN books b ON b.book_id = ba.book_id
LEFT JOIN book_copies bc ON bc.book_id = b.book_id
LEFT JOIN loans l ON l.copy_id = bc.copy_id
GROUP BY a.author_id, author_name, a.country
ORDER BY total_loans DESC, catalog_titles DESC, author_name;

-- 6. Open overdue loans as of a reproducible reporting date.
SET @report_date = '2026-05-13';

SELECT
    l.loan_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    b.title,
    bc.barcode,
    l.loaned_on,
    l.due_on,
    DATEDIFF(@report_date, l.due_on) AS days_overdue
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies bc ON bc.copy_id = l.copy_id
JOIN books b ON b.book_id = bc.book_id
WHERE l.status = 'open'
  AND l.due_on < @report_date
ORDER BY days_overdue DESC, member_name;

-- 7. Inventory count by genre and copy status.
SELECT
    g.genre_name,
    COUNT(DISTINCT b.book_id) AS title_count,
    COUNT(bc.copy_id) AS copy_count,
    SUM(bc.status = 'available') AS available_count,
    SUM(bc.status = 'on_loan') AS on_loan_count,
    SUM(bc.status = 'maintenance') AS maintenance_count,
    SUM(bc.status = 'lost') AS lost_count
FROM genres g
LEFT JOIN books b ON b.genre_id = g.genre_id
LEFT JOIN book_copies bc ON bc.book_id = b.book_id
GROUP BY g.genre_id, g.genre_name
ORDER BY copy_count DESC, g.genre_name;

-- 8. Books with no borrowing activity in the seeded reporting period.
SELECT
    b.title,
    g.genre_name,
    b.added_on,
    COUNT(bc.copy_id) AS copy_count
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
LEFT JOIN book_copies bc ON bc.book_id = b.book_id
LEFT JOIN loans l ON l.copy_id = bc.copy_id
WHERE l.loan_id IS NULL
GROUP BY b.book_id, b.title, g.genre_name, b.added_on
ORDER BY b.added_on, b.title;

-- 9. Catalog aging report for collection planning.
SELECT
    g.genre_name,
    MIN(b.publication_year) AS oldest_publication_year,
    MAX(b.publication_year) AS newest_publication_year,
    ROUND(AVG(2026 - b.publication_year), 1) AS avg_title_age_years,
    COUNT(*) AS title_count
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
GROUP BY g.genre_id, g.genre_name
ORDER BY avg_title_age_years DESC;

-- 10. Members with late-return history.
SELECT
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    COUNT(r.return_id) AS returned_loans,
    SUM(r.returned_on > l.due_on) AS late_returns,
    COALESCE(SUM(r.late_fee), 0.00) AS fees_paid
FROM members m
JOIN loans l ON l.member_id = m.member_id
JOIN returns r ON r.loan_id = l.loan_id
GROUP BY m.member_id, member_name
HAVING late_returns > 0
ORDER BY late_returns DESC, fees_paid DESC;
