CREATE DATABASE itunes_project;
USE itunes_project;

CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    last_name VARCHAR(50),
    first_name VARCHAR(50),
    title VARCHAR(100),
    reports_to INT,
    levels INT,
    birthdate DATETIME,
    hire_date DATETIME,
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(20),
    phone VARCHAR(30),
    fax VARCHAR(30),
    email VARCHAR(100)
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    company VARCHAR(100),
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(20),
    phone VARCHAR(30),
    fax VARCHAR(30),
    email VARCHAR(100),
    support_rep_id INT,
    FOREIGN KEY (support_rep_id) REFERENCES employee(employee_id)
);
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    company VARCHAR(100),
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(20),
    phone VARCHAR(30),
    fax VARCHAR(30),
    email VARCHAR(100),
    support_rep_id INT,
    FOREIGN KEY (support_rep_id) REFERENCES employee(employee_id)
);

CREATE TABLE artist (
    artist_id INT PRIMARY KEY,
    name VARCHAR(200)
);

CREATE TABLE album (
    album_id INT PRIMARY KEY,
    title VARCHAR(200),
    artist_id INT,
    FOREIGN KEY (artist_id) REFERENCES artist(artist_id)
);

CREATE TABLE genre (
    genre_id INT PRIMARY KEY,
    name VARCHAR(120)
);

CREATE TABLE media_type (
    media_type_id INT PRIMARY KEY,
    name VARCHAR(120)
);

CREATE TABLE track (
    track_id INT PRIMARY KEY,
    name VARCHAR(200),
    album_id INT,
    media_type_id INT,
    genre_id INT,
    composer VARCHAR(220),
    milliseconds INT,
    bytes INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (album_id) REFERENCES album(album_id),
    FOREIGN KEY (media_type_id) REFERENCES media_type(media_type_id),
    FOREIGN KEY (genre_id) REFERENCES genre(genre_id)
);

CREATE TABLE invoice (
    invoice_id INT PRIMARY KEY,
    customer_id INT,
    invoice_date DATETIME,
    billing_address VARCHAR(200),
    billing_city VARCHAR(50),
    billing_state VARCHAR(50),
    billing_country VARCHAR(50),
    billing_postal_code VARCHAR(20),
    total DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE invoice_line (
    invoice_line_id INT PRIMARY KEY,
    invoice_id INT,
    track_id INT,
    unit_price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id)
);

CREATE TABLE playlist (
    playlist_id INT PRIMARY KEY,
    name VARCHAR(120)
);

CREATE TABLE playlist_track (
    playlist_id INT,
    track_id INT,
    PRIMARY KEY (playlist_id, track_id),
    FOREIGN KEY (playlist_id) REFERENCES playlist(playlist_id),
    FOREIGN KEY (track_id) REFERENCES track(track_id)
);
SELECT COUNT(*) FROM employee;
SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/employee.csv'
INTO TABLE employee
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

ALTER TABLE employee
MODIFY levels VARCHAR(10);


ALTER TABLE employee MODIFY birthdate VARCHAR(30);
ALTER TABLE employee MODIFY hire_date VARCHAR(30);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/employee.csv'
INTO TABLE employee
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@employee_id,@last_name,@first_name,@title,@reports_to,@levels,
 @birthdate,@hire_date,@address,@city,@state,@country,@postal_code,
 @phone,@fax,@email)

SET
employee_id = @employee_id,
last_name = @last_name,
first_name = @first_name,
title = @title,
reports_to = NULLIF(@reports_to,''),
levels = @levels,
birthdate = @birthdate,
hire_date = @hire_date,
address = @address,
city = @city,
state = @state,
country = @country,
postal_code = @postal_code,
phone = @phone,
fax = @fax,
email = @email;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/artist.csv'
INTO TABLE artist
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

ALTER TABLE artist
MODIFY name TEXT;
SELECT COUNT(*) FROM artist;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/genre.csv'
INTO TABLE genre
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE artist;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE artist;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE artist;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/artist_clean.csv'
INTO TABLE artist
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SET FOREIGN_KEY_CHECKS = 1;
SELECT COUNT(*) FROM artist;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE artist;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/artist_fixed.csv'
INTO TABLE artist
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SET FOREIGN_KEY_CHECKS = 1;

SELECT COUNT(*) FROM artist;

ALTER TABLE track MODIFY name TEXT;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/album.csv'
INTO TABLE album
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



-- Media Type Table Import
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/media_type.csv'
INTO TABLE media_type
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Playlist Table Import
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/playlist.csv'
INTO TABLE playlist
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Track Table Import
ALTER TABLE track MODIFY name TEXT;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/track.csv'
INTO TABLE track
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Customer Table Import
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customer.csv'
INTO TABLE customer
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Invoice Table Import
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/invoice.csv'
INTO TABLE invoice
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM invoice;

-- Invoice Line Table Import
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/invoice_line.csv'
INTO TABLE invoice_line
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Playlist Track Table Import
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/playlist_track.csv'
INTO TABLE playlist_track
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM customer;
SELECT COUNT(*) FROM invoice;
SELECT COUNT(*) FROM invoice_line;
SELECT COUNT(*) FROM playlist_track;


-- =========================
-- MUSIC STORE ANALYSIS QUERIES
-- =========================



-- Q1: Find the senior most employee based on job level

SELECT *
FROM employee
ORDER BY levels DESC
LIMIT 1;




-- Q2: Find countries that have the most invoices
 
SELECT billing_country,
       COUNT(*) AS total_invoices
FROM invoice
GROUP BY billing_country
ORDER BY total_invoices DESC;



 
-- Q3: Find the top 3 highest invoice totals
 
SELECT total
FROM invoice
ORDER BY total DESC
LIMIT 3;




-- Q4: Find the city that generated the highest revenue

SELECT billing_city,
       SUM(total) AS total_revenue
FROM invoice
GROUP BY billing_city
ORDER BY total_revenue DESC
LIMIT 1;




-- Q5: Identify the best customer (highest spender)

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 1;


 


-- Q6: Customers who purchased Rock music
SELECT DISTINCT 
    c.email,
    c.first_name,
    c.last_name,
    g.name AS genre
FROM customer c
JOIN invoice i 
    ON c.customer_id = i.customer_id
JOIN invoice_line il 
    ON i.invoice_id = il.invoice_id
JOIN track t 
    ON il.track_id = t.track_id
JOIN genre g 
    ON t.genre_id = g.genre_id
WHERE g.name LIKE '%Rock%'
ORDER BY c.email;

-- Q7: Top 10 artists with most Rock songs
SELECT 
    ar.name AS artist_name,
    COUNT(t.track_id) AS track_count
FROM artist ar
JOIN album al 
    ON ar.artist_id = al.artist_id
JOIN track t 
    ON al.album_id = t.album_id
JOIN genre g 
    ON t.genre_id = g.genre_id
WHERE g.name LIKE '%Rock%'
GROUP BY ar.artist_id, ar.name
ORDER BY track_count DESC
LIMIT 10;

-- Q8: Return tracks longer than average song length

SELECT name,
       milliseconds
FROM track
WHERE milliseconds >
      (SELECT AVG(milliseconds) FROM track)
ORDER BY milliseconds DESC;




-- Q9: Find how much each customer spent on each artist

SELECT c.first_name,
       c.last_name,
       ar.name AS artist_name,
       SUM(il.unit_price * il.quantity) AS total_spent
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
JOIN invoice_line il ON i.invoice_id = il.invoice_id
JOIN track t ON il.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY c.customer_id, ar.artist_id
ORDER BY total_spent DESC;




-- Q10: Find most popular music genre for each country

WITH genre_sales AS (
    SELECT c.country,
           g.name,
           COUNT(*) AS purchases
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    JOIN invoice_line il ON i.invoice_id = il.invoice_id
    JOIN track t ON il.track_id = t.track_id
    JOIN genre g ON t.genre_id = g.genre_id
    GROUP BY c.country, g.genre_id
),
max_genre AS (
    SELECT country,
           MAX(purchases) AS max_purchase
    FROM genre_sales
    GROUP BY country
)
SELECT gs.country,
       gs.name,
       gs.purchases
FROM genre_sales gs
JOIN max_genre mg
ON gs.country = mg.country
AND gs.purchases = mg.max_purchase
ORDER BY gs.country;




-- Q11: Find the top spending customer in each country

WITH customer_spending AS (
    SELECT c.country,
           c.customer_id,
           c.first_name,
           c.last_name,
           SUM(i.total) AS total_spent
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    GROUP BY c.country, c.customer_id
),
max_spending AS (
    SELECT country,
           MAX(total_spent) AS max_total
    FROM customer_spending
    GROUP BY country
)
SELECT cs.country,
       cs.first_name,
       cs.last_name,
       cs.total_spent
FROM customer_spending cs
JOIN max_spending ms
ON cs.country = ms.country
AND cs.total_spent = ms.max_total
ORDER BY cs.country;




-- Q12: Find the most popular artists based on sales

SELECT ar.name,
       COUNT(il.invoice_line_id) AS purchases
FROM artist ar
JOIN album al ON ar.artist_id = al.artist_id
JOIN track t ON al.album_id = t.album_id
JOIN invoice_line il ON t.track_id = il.track_id
GROUP BY ar.artist_id
ORDER BY purchases DESC;




-- Q13: Find the most popular song (highest sales)

SELECT t.name,
       COUNT(il.invoice_line_id) AS total_sales
FROM track t
JOIN invoice_line il ON t.track_id = il.track_id
GROUP BY t.track_id
ORDER BY total_sales DESC
LIMIT 1;




-- Q14: Find average price of tracks per media type

SELECT mt.name,
       AVG(t.unit_price) AS avg_price
FROM track t
JOIN media_type mt ON t.media_type_id = mt.media_type_id
GROUP BY mt.media_type_id;




-- Q15: Find countries with highest purchase counts

SELECT billing_country,
       COUNT(invoice_id) AS total_purchases
FROM invoice
GROUP BY billing_country
ORDER BY total_purchases DESC;
