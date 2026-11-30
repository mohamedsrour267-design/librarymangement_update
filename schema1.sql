DROP DATABASE IF EXISTS Librarry;

CREATE DATABASE Librarry;

USE Librarry;


CREATE TABLE AUTHOR (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);


CREATE TABLE PUBLISHER (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);


CREATE TABLE CATEGORY (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);


CREATE TABLE BOOK (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    publish_year INT,
    author_id INT,
    publisher_id INT,
    category_id INT,

    FOREIGN KEY (author_id)
        REFERENCES AUTHOR(author_id)
        ON DELETE CASCADE,

    FOREIGN KEY (publisher_id)
        REFERENCES PUBLISHER(publisher_id),

    FOREIGN KEY (category_id)
        REFERENCES CATEGORY(category_id)
);


CREATE TABLE MEMBER (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    join_date DATE NOT NULL
);



CREATE TABLE LOAN (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE NULL,

    FOREIGN KEY (book_id)
        REFERENCES BOOK(book_id)
        ON DELETE CASCADE,

    FOREIGN KEY (member_id)
        REFERENCES MEMBER(member_id)
);



INSERT INTO AUTHOR (name, country)
VALUES
('Ahmed Khaled Tawfik', 'Egypt'),
('Naguib Mahfouz', 'Egypt'),
('William Shakespeare', 'England'),
('Victor Hugo', 'France'),
('Hassan El Sayed', 'Egypt');


INSERT INTO PUBLISHER (name, country)
VALUES
('Dar El Shorouk', 'Egypt'),
('Penguin Books', 'England'),
('Gallimard', 'France');



INSERT INTO CATEGORY (name)
VALUES
('Novel'),
('Horror'),
('Drama');


INSERT INTO BOOK
(title, price, publish_year, author_id, publisher_id, category_id)
VALUES
('Utopia', 150.00, 2008, 1, 1, 1),
('The Blue Elephant', 200.00, 2012, 1, 1, 2),
('Palace Walk', 180.00, 1956, 2, 1, 1),
('Miramar', 160.00, 1967, 2, 1, 1),
('Hamlet', 120.00, 1603, 3, 2, 3),
('Macbeth', 130.00, 1606, 3, 2, 3),
('Les Miserables', 19.50, 1862, 4, 3, 1),
('The Hunchback of Notre-Dame', 90.00, 1831, 4, 3, 1),
('The Alchemist', 85.00, 1988, 1, 2, 1),
('The Thief and the Dogs', 75.00, 1961, 2, 1, 1);


INSERT INTO MEMBER (name, email, join_date)
VALUES
('Ahmed Ali', 'ahmed@gmail.com', '2026-01-10'),
('Sara Mohamed', 'sara@gmail.com', '2026-02-15'),
('Omar Hassan', 'omar@gmail.com', '2026-03-20'),
('Mona Adel', 'mona@gmail.com', '2026-04-05'),
('Youssef Samir', 'youssef@gmail.com', '2026-05-12');


INSERT INTO LOAN
(book_id, member_id, loan_date, return_date)
VALUES
(1, 1, '2026-10-01', '2026-10-10'),
(2, 2, '2026-10-02', '2026-10-12'),
(3, 3, '2026-10-03', '2026-10-15'),
(4, 1, '2026-10-05', '2026-10-20'),
(5, 2, '2026-10-06', '2026-10-16'),
(6, 3, '2026-10-07', '2026-10-17'),
(1, 4, '2026-10-08', '2026-10-18'),
(2, 1, '2026-10-09', '2026-10-19'),
(3, 2, '2026-10-10', '2026-10-21'),
(5, 4, '2026-10-11', NULL),
(6, 3, '2026-10-12', NULL),
(8, 1, '2026-10-13', '2026-10-23');

SELECT * FROM AUTHOR;
SELECT * FROM PUBLISHER;
SELECT * FROM CATEGORY;
SELECT * FROM BOOK;
SELECT * FROM MEMBER;
SELECT * FROM LOAN;