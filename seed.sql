-- Seed data for the Library Management System.
-- Run after schema.sql.

USE library_management;

INSERT INTO genres (genre_name, shelf_code) VALUES
('Classic Literature', 'CL-100'),
('Science Fiction', 'SF-210'),
('Mystery', 'MY-320'),
('History', 'HI-430'),
('Technology', 'TE-540'),
('Business', 'BU-650'),
('Young Adult', 'YA-760'),
('Biography', 'BI-870');

INSERT INTO authors (first_name, last_name, country, birth_year) VALUES
('Jane', 'Austen', 'United Kingdom', 1775),
('George', 'Orwell', 'United Kingdom', 1903),
('Octavia', 'Butler', 'United States', 1947),
('Agatha', 'Christie', 'United Kingdom', 1890),
('Yuval Noah', 'Harari', 'Israel', 1976),
('Walter', 'Isaacson', 'United States', 1952),
('Eric', 'Ries', 'United States', 1978),
('Suzanne', 'Collins', 'United States', 1962),
('Andy', 'Weir', 'United States', 1972),
('Chinua', 'Achebe', 'Nigeria', 1930),
('Robert', 'Cecil Martin', 'United States', 1952),
('Mary', 'Shelley', 'United Kingdom', 1797);

INSERT INTO books (isbn, title, genre_id, publication_year, publisher, language_code, pages, added_on) VALUES
('9780141439518', 'Pride and Prejudice', 1, 1813, 'Penguin Classics', 'EN', 432, '2024-01-15'),
('9780451524935', '1984', 1, 1949, 'Signet Classics', 'EN', 328, '2024-01-15'),
('9780446675505', 'Kindred', 2, 1979, 'Beacon Press', 'EN', 288, '2024-02-10'),
('9780062073488', 'And Then There Were None', 3, 1939, 'William Morrow', 'EN', 272, '2024-02-12'),
('9780062316110', 'Sapiens', 4, 2011, 'Harper', 'EN', 464, '2024-03-01'),
('9781451648539', 'Steve Jobs', 8, 2011, 'Simon & Schuster', 'EN', 656, '2024-03-01'),
('9780307887894', 'The Lean Startup', 6, 2011, 'Crown Business', 'EN', 336, '2024-03-15'),
('9780439023528', 'The Hunger Games', 7, 2008, 'Scholastic Press', 'EN', 374, '2024-04-05'),
('9780553418026', 'The Martian', 2, 2011, 'Crown', 'EN', 384, '2024-04-05'),
('9780385474542', 'Things Fall Apart', 1, 1958, 'Anchor Books', 'EN', 224, '2024-04-20'),
('9780132350884', 'Clean Code', 5, 2008, 'Prentice Hall', 'EN', 464, '2024-05-02'),
('9780486282114', 'Frankenstein', 2, 1818, 'Dover Publications', 'EN', 166, '2024-05-02'),
('9780007119318', 'Murder on the Orient Express', 3, 1934, 'HarperCollins', 'EN', 274, '2024-05-18'),
('9780061120084', 'To Kill a Mockingbird', 1, 1960, 'Harper Perennial', 'EN', 336, '2024-06-01');

INSERT INTO book_authors (book_id, author_id, author_order) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(4, 4, 1),
(5, 5, 1),
(6, 6, 1),
(7, 7, 1),
(8, 8, 1),
(9, 9, 1),
(10, 10, 1),
(11, 11, 1),
(12, 12, 1),
(13, 4, 1),
(14, 2, 1);

INSERT INTO book_copies (book_id, barcode, acquired_on, location, status) VALUES
(1, 'LMS-0001', '2024-01-15', 'Aisle A1', 'available'),
(1, 'LMS-0002', '2024-01-15', 'Aisle A1', 'on_loan'),
(2, 'LMS-0003', '2024-01-15', 'Aisle A2', 'on_loan'),
(2, 'LMS-0004', '2024-08-01', 'Aisle A2', 'available'),
(3, 'LMS-0005', '2024-02-10', 'Aisle B1', 'available'),
(3, 'LMS-0006', '2024-02-10', 'Aisle B1', 'on_loan'),
(4, 'LMS-0007', '2024-02-12', 'Aisle C1', 'available'),
(4, 'LMS-0008', '2024-07-20', 'Aisle C1', 'maintenance'),
(5, 'LMS-0009', '2024-03-01', 'Aisle D1', 'on_loan'),
(5, 'LMS-0010', '2024-03-01', 'Aisle D1', 'available'),
(6, 'LMS-0011', '2024-03-01', 'Aisle H1', 'available'),
(7, 'LMS-0012', '2024-03-15', 'Aisle F1', 'available'),
(7, 'LMS-0013', '2024-09-12', 'Aisle F1', 'on_loan'),
(8, 'LMS-0014', '2024-04-05', 'Aisle G1', 'on_loan'),
(8, 'LMS-0015', '2024-04-05', 'Aisle G1', 'available'),
(9, 'LMS-0016', '2024-04-05', 'Aisle B2', 'available'),
(9, 'LMS-0017', '2024-10-01', 'Aisle B2', 'on_loan'),
(10, 'LMS-0018', '2024-04-20', 'Aisle A3', 'available'),
(10, 'LMS-0019', '2024-04-20', 'Aisle A3', 'available'),
(11, 'LMS-0020', '2024-05-02', 'Aisle E1', 'available'),
(11, 'LMS-0021', '2024-05-02', 'Aisle E1', 'on_loan'),
(12, 'LMS-0022', '2024-05-02', 'Aisle B3', 'available'),
(13, 'LMS-0023', '2024-05-18', 'Aisle C2', 'on_loan'),
(13, 'LMS-0024', '2024-05-18', 'Aisle C2', 'available'),
(14, 'LMS-0025', '2024-06-01', 'Aisle A4', 'available'),
(14, 'LMS-0026', '2024-06-01', 'Aisle A4', 'available');

INSERT INTO members (first_name, last_name, email, phone, joined_on, membership_status) VALUES
('Amina', 'Ndlovu', 'amina.ndlovu@example.com', '+263 77 100 1001', '2024-01-08', 'active'),
('Brian', 'Moyo', 'brian.moyo@example.com', '+263 77 100 1002', '2024-01-20', 'active'),
('Chipo', 'Dube', 'chipo.dube@example.com', '+263 77 100 1003', '2024-02-14', 'active'),
('Daniel', 'Maphosa', 'daniel.maphosa@example.com', '+263 77 100 1004', '2024-03-02', 'paused'),
('Elena', 'Garcia', 'elena.garcia@example.com', '+263 77 100 1005', '2024-03-18', 'active'),
('Farai', 'Mutasa', 'farai.mutasa@example.com', '+263 77 100 1006', '2024-04-11', 'active'),
('Grace', 'Kim', 'grace.kim@example.com', '+263 77 100 1007', '2024-05-05', 'active'),
('Hassan', 'Patel', 'hassan.patel@example.com', '+263 77 100 1008', '2024-06-09', 'expired');

INSERT INTO loans (copy_id, member_id, loaned_on, due_on, status) VALUES
(2, 1, '2026-04-20', '2026-05-04', 'open'),
(3, 2, '2026-04-22', '2026-05-06', 'open'),
(6, 3, '2026-05-01', '2026-05-15', 'open'),
(9, 5, '2026-04-27', '2026-05-11', 'open'),
(13, 6, '2026-05-07', '2026-05-21', 'open'),
(14, 7, '2026-05-08', '2026-05-22', 'open'),
(17, 1, '2026-05-09', '2026-05-23', 'open'),
(21, 2, '2026-04-29', '2026-05-13', 'open'),
(23, 3, '2026-05-10', '2026-05-24', 'open'),
(1, 1, '2026-01-10', '2026-01-24', 'returned'),
(4, 2, '2026-01-15', '2026-01-29', 'returned'),
(5, 3, '2026-01-20', '2026-02-03', 'returned'),
(7, 1, '2026-02-01', '2026-02-15', 'returned'),
(10, 4, '2026-02-03', '2026-02-17', 'returned'),
(12, 5, '2026-02-05', '2026-02-19', 'returned'),
(15, 6, '2026-02-12', '2026-02-26', 'returned'),
(16, 7, '2026-02-20', '2026-03-06', 'returned'),
(18, 1, '2026-03-01', '2026-03-15', 'returned'),
(19, 2, '2026-03-08', '2026-03-22', 'returned'),
(20, 3, '2026-03-14', '2026-03-28', 'returned'),
(22, 5, '2026-03-18', '2026-04-01', 'returned'),
(24, 6, '2026-03-22', '2026-04-05', 'returned'),
(25, 7, '2026-04-01', '2026-04-15', 'returned'),
(26, 1, '2026-04-05', '2026-04-19', 'returned');

INSERT INTO returns (loan_id, returned_on, condition_on_return, late_fee, notes) VALUES
(10, '2026-01-21', 'good', 0.00, 'Returned early'),
(11, '2026-01-30', 'good', 0.50, 'One day late'),
(12, '2026-02-01', 'good', 0.00, 'Returned on weekend drop box'),
(13, '2026-02-16', 'worn', 0.50, 'Cover slightly worn'),
(14, '2026-02-17', 'good', 0.00, 'Returned on due date'),
(15, '2026-02-23', 'good', 2.00, 'Four days late'),
(16, '2026-02-25', 'good', 0.00, 'Returned early'),
(17, '2026-03-10', 'damaged', 2.00, 'Minor water damage'),
(18, '2026-03-14', 'good', 0.00, 'Returned early'),
(19, '2026-03-29', 'good', 3.50, 'One week late'),
(20, '2026-03-27', 'good', 0.00, 'Returned early'),
(21, '2026-04-01', 'good', 0.00, 'Returned on due date'),
(22, '2026-04-07', 'worn', 1.00, 'Two days late'),
(23, '2026-04-13', 'good', 0.00, 'Returned early'),
(24, '2026-04-22', 'good', 1.50, 'Three days late');
