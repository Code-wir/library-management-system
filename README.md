# Library Management System SQL Project

A portfolio-ready MySQL project that models a public library catalog and borrowing workflow. The database supports core library operations while emphasizing catalog analytics: availability, genre and author demand, inventory health, late returns, and member borrowing behavior.

## Project Highlights

- Normalized MySQL schema with books, authors, genres, copies, members, loans, and returns
- Realistic seed data for a small library collection
- Catalog analytics queries written for portfolio review and business insight
- Reproducible setup with plain `.sql` files and no application dependencies

## Database Design

The schema is designed around individual physical book copies, because a library can own multiple copies of the same title and each copy can have a different loan status.

| Table | Purpose |
| --- | --- |
| `genres` | Catalog categories and shelf codes |
| `authors` | Author reference data |
| `books` | Title-level catalog records |
| `book_authors` | Many-to-many relationship between books and authors |
| `book_copies` | Physical inventory with barcode, location, and status |
| `members` | Library member records |
| `loans` | Borrowing events for specific copies |
| `returns` | Return details, item condition, and late fees |

## Files

| File | Description |
| --- | --- |
| `schema.sql` | Creates the `library_management` database, tables, keys, constraints, and indexes |
| `seed.sql` | Adds sample genres, authors, books, copies, members, loans, and returns |
| `queries.sql` | Provides analytics queries for catalog and borrowing insights |

## How to Run

Install MySQL 8.0 or newer, then run the scripts in order:

```sh
mysql -u root -p < schema.sql
mysql -u root -p < seed.sql
mysql -u root -p < queries.sql
```

To inspect the database interactively:

```sh
mysql -u root -p
```

```sql
USE library_management;
SHOW TABLES;
SELECT COUNT(*) AS total_books FROM books;
```

## Analytics Included

The `queries.sql` file answers practical questions a library manager might ask:

- Which titles have available, borrowed, or unavailable copies?
- Which books are borrowed most often?
- Which members are the most active?
- Which genres and authors drive the most borrowing?
- Which open loans are overdue as of the reporting date?
- How is inventory distributed by genre and copy status?
- Which books have not been borrowed in the seeded period?
- Which catalog areas are aging and may need refresh planning?
- Which members have a late-return history?

## Example Insight

The project is intentionally seeded so that some books are currently on loan, some copies are available, one copy is in maintenance, and several completed returns include late fees. This makes the analytics queries return useful results instead of empty demo tables.

For example, the overdue-loans query uses a reproducible reporting date:

```sql
SET @report_date = '2026-05-13';
```

That keeps portfolio screenshots and query results stable across machines.

## Portfolio Talking Points

This project demonstrates:

- Relational modeling with one-to-many and many-to-many relationships
- Primary keys, foreign keys, unique constraints, checks, and indexes
- Inventory modeling at both title and physical-copy levels
- SQL aggregation, conditional totals, joins, `GROUP_CONCAT`, `HAVING`, and date calculations
- Business-style analytics from operational data

## Suggested Extensions

- Add stored procedures for checking out and returning books
- Add views for common reporting queries
- Add triggers to keep `book_copies.status` synchronized with loan activity
- Add role-based users for librarians and analysts
- Build a simple dashboard on top of the analytics queries
