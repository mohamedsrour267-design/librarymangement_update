DROP DATABASE IF EXISTS Librarry;

CREATE DATABASE Librarry;

USE Librarry;

-- 1. AUTHOR

CREATE TABLE AUTHOR (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);

-- 2. PUBLISHER


CREATE TABLE PUBLISHER (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);

-- 3. CATEGORY

CREATE TABLE CATEGORY (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- 4. BOOK

CREATE TABLE BOOK (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    publish_year INT,
    author_id INT,
    publisher_id INT,
    category_id INT,

    CONSTRAINT fk_book_author
        FOREIGN KEY (author_id)
        REFERENCES AUTHOR(author_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_book_publisher
        FOREIGN KEY (publisher_id)
        REFERENCES PUBLISHER(publisher_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_book_category
        FOREIGN KEY (category_id)
        REFERENCES CATEGORY(category_id)
        ON DELETE CASCADE
);


-- 5. MEMBER

CREATE TABLE MEMBER (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    join_date DATE NOT NULL
);


-- 6. LOAN

CREATE TABLE LOAN (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE NULL,

    CONSTRAINT fk_loan_book
        FOREIGN KEY (book_id)
        REFERENCES BOOK(book_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_loan_member
        FOREIGN KEY (member_id)
        REFERENCES MEMBER(member_id)
        ON DELETE CASCADE
);


-- 7. REVIEW

CREATE TABLE REVIEW (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    rating INT NOT NULL,
    review_date DATE NOT NULL,

    CONSTRAINT fk_review_book
        FOREIGN KEY (book_id)
        REFERENCES BOOK(book_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_review_member
        FOREIGN KEY (member_id)
        REFERENCES MEMBER(member_id)
        ON DELETE CASCADE,

    CONSTRAINT chk_review_rating
        CHECK (rating BETWEEN 1 AND 5),

    CONSTRAINT unique_book_member
        UNIQUE (book_id, member_id)
);


-- BONUS: BOOK_DETAILS VIEW

CREATE VIEW book_details AS

SELECT
    b.book_id,
    b.title,
    b.price,
    b.publish_year,
    a.author_id,
    a.name AS author_name,
    a.country AS author_country,
    p.publisher_id,
    p.name AS publisher_name,
    p.country AS publisher_country,
    c.category_id,
    c.name AS category_name

FROM BOOK b

JOIN AUTHOR a
    ON b.author_id = a.author_id

JOIN PUBLISHER p
    ON b.publisher_id = p.publisher_id

JOIN CATEGORY c
    ON b.category_id = c.category_id;