-- Library Management System
-- MySQL 8.0+ schema for a catalog analytics portfolio project.

DROP DATABASE IF EXISTS library_management;
CREATE DATABASE library_management;
USE library_management;

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(80) NOT NULL UNIQUE,
    shelf_code VARCHAR(12) NOT NULL UNIQUE
);

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    country VARCHAR(80),
    birth_year SMALLINT,
    CONSTRAINT uq_author_name UNIQUE (first_name, last_name)
);

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(180) NOT NULL,
    genre_id INT NOT NULL,
    publication_year SMALLINT NOT NULL,
    publisher VARCHAR(120) NOT NULL,
    language_code CHAR(2) NOT NULL DEFAULT 'EN',
    pages INT NOT NULL,
    added_on DATE NOT NULL,
    CONSTRAINT fk_books_genre
        FOREIGN KEY (genre_id) REFERENCES genres(genre_id),
    CONSTRAINT chk_books_pages CHECK (pages > 0)
);

CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    author_order TINYINT NOT NULL DEFAULT 1,
    PRIMARY KEY (book_id, author_id),
    CONSTRAINT fk_book_authors_book
        FOREIGN KEY (book_id) REFERENCES books(book_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_book_authors_author
        FOREIGN KEY (author_id) REFERENCES authors(author_id)
        ON DELETE RESTRICT
);

CREATE TABLE book_copies (
    copy_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    barcode VARCHAR(30) NOT NULL UNIQUE,
    acquired_on DATE NOT NULL,
    location VARCHAR(40) NOT NULL,
    status ENUM('available', 'on_loan', 'maintenance', 'lost') NOT NULL DEFAULT 'available',
    CONSTRAINT fk_book_copies_book
        FOREIGN KEY (book_id) REFERENCES books(book_id)
        ON DELETE CASCADE
);

CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(160) NOT NULL UNIQUE,
    phone VARCHAR(30),
    joined_on DATE NOT NULL,
    membership_status ENUM('active', 'paused', 'expired') NOT NULL DEFAULT 'active'
);

CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    copy_id INT NOT NULL,
    member_id INT NOT NULL,
    loaned_on DATE NOT NULL,
    due_on DATE NOT NULL,
    status ENUM('open', 'returned', 'lost') NOT NULL DEFAULT 'open',
    CONSTRAINT fk_loans_copy
        FOREIGN KEY (copy_id) REFERENCES book_copies(copy_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_loans_member
        FOREIGN KEY (member_id) REFERENCES members(member_id)
        ON DELETE RESTRICT,
    CONSTRAINT chk_loans_due_date CHECK (due_on >= loaned_on)
);

CREATE TABLE returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL UNIQUE,
    returned_on DATE NOT NULL,
    condition_on_return ENUM('good', 'worn', 'damaged') NOT NULL DEFAULT 'good',
    late_fee DECIMAL(6,2) NOT NULL DEFAULT 0.00,
    notes VARCHAR(255),
    CONSTRAINT fk_returns_loan
        FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
        ON DELETE CASCADE,
    CONSTRAINT chk_returns_late_fee CHECK (late_fee >= 0)
);

CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_books_genre ON books(genre_id);
CREATE INDEX idx_copies_book_status ON book_copies(book_id, status);
CREATE INDEX idx_loans_member ON loans(member_id);
CREATE INDEX idx_loans_copy_status ON loans(copy_id, status);
CREATE INDEX idx_loans_dates ON loans(loaned_on, due_on);
