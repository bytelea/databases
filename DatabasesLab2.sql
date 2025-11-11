-- lab2_sql_practice_yourstudentnumber.sql
-- Module: Introduction to Databases
-- Lab Assignment: SQL Practice Lab 2, Week 2
-- Note: This lab is corrected in-lab. Marks begin after one hour and may be adjusted near the end.
-- For your records, upload to Brightspace (good practice for the Lab Test).
-- If you don’t have the Authors schema set up, the .sql is on Brightspace or the Padlet.
-- Assignment Compiler: Colette Kirwan
-- Assignment Type: Lab
-- Weighting: 3%
-- Assignment Date: 25/09/2025
-- Due Date: Today, 6:00 PM
-- LAB POLICY: NO GEN AI FOR CODE CREATION
-- Suggested filename: lab1_sql_practice_yourstudentnumber.sql

-- Deliverable:
-- • Submit one `.sql` script containing all your answers.
-- • Copy this template into your file first.
-- • Insert your answers directly under each question in the template.
-- • Use comments (--) to number and label each question and to include short text answers where required.
-- • Test each query after you write it by highlighting it and pressing Run in your SQL editor.


/* ------------------------------------------------------
   Helpful Reference SQL (use as needed)
---------------------------------------------------------*/

-- 1) Inspect table columns and data types using information_schema (example for `authors`):
SELECT table_schema,
       table_name,
       column_name,
       data_type,
       character_maximum_length
FROM information_schema.columns
WHERE table_name = 'authors'
ORDER BY ordinal_position;

-- 2) Count all rows in a table (COUNT(*)) — example for `authors`:
SELECT COUNT(*) AS row_count
FROM authors;

-- 3) Count distinct values — example for distinct book types in `titles`:
SELECT COUNT(DISTINCT type) AS distinct_type_count
FROM titles;


/* ======================================================
   Lab Questions
=========================================================*/

/* ------------------------------
   Q1 – Authors Table (Theory)
-------------------------------*/
-- Q1(a): What is the primary key?  Write your theory answer on this same line:
-- the column that uniquely identifies each row in the table 

-- Q1(b): What is the foreign key?  Write your theory answer on this same line:
-- a column that creates a relationship between two tables

-- Q1(c): What is the degree?  Write your theory answer on this same line:
-- the number of attributes (columns) in the table

-- Q1(d): What is the domain of `address`? Use information_schema to confirm.  Write your theory answer on this same line:
--its data type is varchar with a maximum length of 40 characters (VARCHAR(40))

-- Q1(e): What is the cardinality (row count) of the table? (Use COUNT(*))  Write your theory answer on this same line:
-- there are 51 rows in the authors table

/* ------------------------------
   Q2 – Royalties Table
-------------------------------*/
-- Q2(1): Write a query to list all rows and columns from the `royalties` table.  (Write your query on the next line)
SELECT * FROM royalties;

-- Q2(2): Write a second query that retrieves the same result in a valid alternative way.  (Write your query on the next line)
SELECT title_id, advance, royalty_rate FROM royalties;

-- Q2(3): Write a query to list only the `title_id` and `advance` values.  (Write your query on the next line)
SELECT title_id, advance FROM royalties;

/* ------------------------------
   Q3 – Book Types
-------------------------------*/
-- In which table would you find book types?  Write your theory answer on this same line:
--in the titles table, its a type column

-- Q3(4): Write a query to list all values of the `type` column (including duplicates).  (Write your query on the next line)
SELECT type FROM titles;

-- Q3(5): Write a query to list only the unique values of `type`.  (Write your query on the next line)
SELECT DISTINCT type FROM titles;

/* ------------------------------
   Q4 – Authors
-------------------------------*/
-- In which table would you find authors?  Write your theory answer on this same line:
--in the authors table

-- Q4(6): Write a query to list the first name, last name, and phone number of authors who live in the Bronx.  (Write your query on the next line)
SELECT au_fname, au_lname, phone FROM authors 
WHERE city = 'Bronx';


/* ------------------------------
   Q5 – Publishers
-------------------------------*/
-- In which table would you find publishers?  Write your theory answer on this same line:
-- in the publishers table

-- Q5(7): Write a query to list the publisher IDs and names of publishers located in New York or Hamburg.  (Write your query on the next line)
SELECT pub_id, pub_name FROM publishers 
WHERE city = 'New York' OR city = 'Hamburg';

/* ------------------------------
   Q6 – Advances
-------------------------------*/
-- In which table would you find title IDs and advances?  Write your theory answer on this same line:
-- in royalties table

-- Q6(8): Write a query to list the title IDs where the advance is between 50,000 and 100,000.  (Write your query on the next line)
SELECT title_id FROM royalties WHERE advance BETWEEN 50000 AND 100000;


/* ------------------------------
   Q7 – Book Titles
-------------------------------*/
-- In which table would you find book names and title IDs?  Write your theory answer on this same line:
-- in titles table

-- Q7(9): Write a query to list the title IDs and book names where the type is either History or Children.  (Write your query on the next line)
SELECT title_id, title_name FROM titles
WHERE type = 'History' OR type = 'Children';

/* ------------------------------
   Q8 – Addresses
-------------------------------*/
-- In which table would you find authors?  Write your theory answer on this same line:
-- in title_authors

-- Q8(J): Write a query to list all authors who live on 'Waldo Ave'.  (Write your query on the next line)
SELECT au_fname,au_lname FROM authors
where address LIKE '%Waldo Ave%';

/* ------------------------------
   Q9 – DISTINCT Practice (Choose Any Two)
-------------------------------*/
-- Q9(10a): List the unique cities of authors.  (Write your query on the next line)
SELECT DISTINCT city FROM authors;

-- Q9(10b): Count the distinct book types in the database.  (Write your query on the next line)
SELECT COUNT(DISTINCT type) AS unique_types
FROM titles;

/* ------------------------------
   Q10 – Pattern Matching (Choose Any Three)
-------------------------------*/
-- Write a query to list:
-- Q10(11a): Authors whose last name starts with 'H'.  (Write your query on the next line)
SELECT au_fname,au_lname FROM authors 
WHERE au_lname LIKE '%H%';

-- Q10(11b): Authors with an apostrophe in their last name.  (Write your query on the next line)
SELECT au_fname,au_lname FROM authors 
WHERE au_lname LIKE '%''%';

-- Q10(11c): Titles that contain a question mark (?).  (Write your query on the next line)
SELECT title_name FROM titles 
WHERE title_name LIKE '%?%';

-- Q10(11d): Publishers whose state is NULL.  (Write your query on the next line)
SELECT pub_name FROM publishers 
WHERE pub_name IS NULL;

-- Q10(11h): Publishers in cities ending in 'burg'.  (Write your query on the next line)
SELECT * FROM publishers 
WHERE city LIKE '%burg';