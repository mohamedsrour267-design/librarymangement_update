USE Librarry;


-- F2.1 - ABOVE THE AVERAGE
-- Scalar Subquery

SELECT
    bd.title,
    bd.price,
    (SELECT AVG(price) FROM BOOK) AS average_price

FROM book_details bd

WHERE bd.price > (
    SELECT AVG(price)
    FROM BOOK
)

ORDER BY bd.price DESC;

-- F2.2 (a) - BOOKS NEVER BORROWED
-- NOT EXISTS

SELECT
    b.book_id,
    b.title,
    b.price

FROM BOOK b

WHERE NOT EXISTS (
    SELECT 1
    FROM LOAN l
    WHERE l.book_id = b.book_id
)

ORDER BY b.title;

-- F2.2 (b) - MEMBERS WHO NEVER BORROWED
-- NOT EXISTS

SELECT
    m.member_id,
    m.name,
    m.email

FROM MEMBER m

WHERE NOT EXISTS (
    SELECT 1
    FROM LOAN l
    WHERE l.member_id = m.member_id
)

ORDER BY m.name;

-- F2.3 (a) - MOST EXPENSIVE BOOK IN EACH CATEGORY
-- Correlated Subquery

SELECT
    bd.category_name,
    bd.title,
    bd.price

FROM book_details bd

WHERE bd.price = (
    SELECT MAX(bd2.price)
    FROM book_details bd2
    WHERE bd2.category_id = bd.category_id
)

ORDER BY bd.category_name;

-- F2.3 (b) - BOOKS ABOVE THEIR CATEGORY AVERAGE
-- Correlated Subquery

SELECT
    bd.category_name,
    bd.title,
    bd.price

FROM book_details bd

WHERE bd.price > (
    SELECT AVG(bd2.price)
    FROM book_details bd2
    WHERE bd2.category_id = bd.category_id
)

ORDER BY bd.category_name, bd.price DESC;

-- F2.4 (a) - ACTIVE MEMBERS
-- Derived Table + AVG
-- Includes members with zero loans

SELECT
    member_data.member_id,
    member_data.member_name,
    member_data.total_loans,
    average_data.average_loans

FROM (
    SELECT
        m.member_id,
        m.name AS member_name,
        COUNT(l.loan_id) AS total_loans

    FROM MEMBER m

    LEFT JOIN LOAN l
        ON m.member_id = l.member_id

    GROUP BY m.member_id, m.name
) AS member_data

CROSS JOIN (
    SELECT AVG(member_totals.total_loans) AS average_loans

    FROM (
        SELECT
            m.member_id,
            COUNT(l.loan_id) AS total_loans

        FROM MEMBER m

        LEFT JOIN LOAN l
            ON m.member_id = l.member_id

        GROUP BY m.member_id
    ) AS member_totals
) AS average_data

WHERE member_data.total_loans > average_data.average_loans

ORDER BY member_data.total_loans DESC;

-- F2.4 (b) - AUTHORS WHO HAVE BORROWED BOOKS
-- EXISTS

SELECT
    a.author_id,
    a.name AS author_name,
    a.country

FROM AUTHOR a

WHERE EXISTS (
    SELECT 1

    FROM BOOK b

    JOIN LOAN l
        ON b.book_id = l.book_id

    WHERE b.author_id = a.author_id
)

ORDER BY a.name;

-- F2.5 (a) - BOOK REVIEWS REPORT
-- LEFT JOIN + CASE + COALESCE

SELECT
    b.book_id,
    b.title,

    COUNT(r.review_id) AS number_of_reviews,

    COALESCE(AVG(r.rating), 0) AS average_rating,

    CASE
        WHEN COUNT(r.review_id) = 0
            THEN 'No review'

        WHEN AVG(r.rating) >= 4.5
            THEN 'Excellent'

        WHEN AVG(r.rating) >= 3.5
            THEN 'Good'

        ELSE 'Fair'
    END AS review_label

FROM BOOK b

LEFT JOIN REVIEW r
    ON b.book_id = r.book_id

GROUP BY b.book_id, b.title

ORDER BY average_rating DESC, b.title;

-- F2.5 (b) - BOOKS ABOVE AVERAGE RATING
-- HAVING + Scalar Subquery

SELECT
    b.book_id,
    b.title,
    AVG(r.rating) AS average_rating

FROM BOOK b

JOIN REVIEW r
    ON b.book_id = r.book_id

GROUP BY b.book_id, b.title

HAVING AVG(r.rating) > (
    SELECT AVG(r2.rating)
    FROM REVIEW r2
)

ORDER BY average_rating DESC;

-- F2.6 (a) - ALL COUNTRIES
-- UNION

SELECT country
FROM AUTHOR
WHERE country IS NOT NULL

UNION

SELECT country
FROM PUBLISHER
WHERE country IS NOT NULL

ORDER BY country;

-- F2.6 (b) - COUNTRIES WITH AUTHORS AND PUBLISHERS
-- INTERSECT

SELECT country
FROM AUTHOR
WHERE country IS NOT NULL

INTERSECT

SELECT country
FROM PUBLISHER
WHERE country IS NOT NULL

ORDER BY country;

-- F2.6 (c) - COUNTRIES WITH AUTHORS BUT NO PUBLISHERS
-- EXCEPT

SELECT country
FROM AUTHOR
WHERE country IS NOT NULL

EXCEPT

SELECT country
FROM PUBLISHER
WHERE country IS NOT NULL

ORDER BY country;

-- F2.6 (d) - AUTHORS AND MEMBERS
-- UNION ALL

SELECT
    name,
    'Author' AS type

FROM AUTHOR

UNION ALL

SELECT
    name,
    'Member' AS type

FROM MEMBER

ORDER BY name;


USE Librarry;

-- BONUS: CREATE BOOK_DETAILS VIEW

CREATE OR REPLACE VIEW book_details AS
SELECT
    b.book_id,
    b.title,
    b.price,
    b.publish_year,
    b.author_id,
    a.name AS author_name,
    a.country AS author_country,
    b.publisher_id,
    p.name AS publisher_name,
    p.country AS publisher_country,
    b.category_id,
    c.name AS category_name

FROM BOOK b

JOIN AUTHOR a
    ON b.author_id = a.author_id

JOIN PUBLISHER p
    ON b.publisher_id = p.publisher_id

JOIN CATEGORY c
    ON b.category_id = c.category_id;

