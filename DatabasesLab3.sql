
-- Q1. List the type, page size, and title name of all book titles,
--     alphabetically ordered by type.
SELECT type, pages, title_name FROM titles ORDER BY type asc;



-- Q2. List the type, page size, price, and title name of all book titles,
--     alphabetically ordered by type and title name.
SELECT type, pages, price, title_name FROM titles ORDER BY title_name; 


-- Q3. List all book titles that contain a word that is 4 letters long,
--     starts with 'W' and ends with 't'.
SELECT title_name FROM titles where title_name LIKE '%W__t%'; 




/* ===========================
   SECTION B — Aggregate Functions
   =========================== */

-- Q4. How many book titles have more than 200 pages?
select count(*) from titles where pages > 200;

-- Q5. How many book titles have less than 200 pages?
select count(*) from titles where pages < 200;


-- Q6. Find the minimum, maximum, and average page size of a book.
select min(pages), max(pages), avg(pages) from titles;


-- Q7. How many authors are in the database?
select count(*) from title_authors;



/* ===========================
   SECTION C — Joins
   =========================== */

-- Q8. List all book titles that were published in Hamburg.
select title_name, city from titles t join publishers p on t.pub_id = p.pub_id where city = 'Hamburg';


-- Q9. List all publishers who have published History books.
select pub_name from titles t join publishers p on t.pub_id = p.pub_id where type = 'history';



-- Q10. List all book titles that were published in Hamburg (Z–A order).
select title_name, city from titles t join publishers p on t.pub_id = p.pub_id where city = 'Hamburg' ORDER BY title_name DESC;



/* ===========================
   SECTION D — Grouping & Having
   =========================== */

-- Q11. For each author_id, show the number of books they have written.
SELECT a.au_id, COUNT(t.title_id) FROM authors a join title_authors t on a.au_id = t.au_id group by a.au_id;

-- Q12. For each author_id who has written more than 2 books, show the count.
SELECT a.au_id, COUNT(t.title_id) FROM authors a join title_authors t on a.au_id = t.au_id group by a.au_id having count(t.title_id) > 2;


-- Q13. For each author (use their names), show the number of books they have written.
SELECT a.au_fname, COUNT(t.title_id) FROM authors a join title_authors t on a.au_id = t.au_id group by a.au_fname;



-- Q14. Show each book type and the average price of books in that type,
--      but only include types where the average price is greater than 15.
select type, avg(price) as avg_price from titles group by type having avg(price) > 15;


-- Q15. Types where AVG(price) is between 15 and 25 AND there are at least 2 titles.
--      (Use both AVG() and COUNT() in HAVING.)
select type, avg(price) as avg_price, count(*) as num_titles from titles group by type having avg(price) between 15 and 25 and count(*) >= 2;


-- Q16. List each author’s name, the titles they have written, and the publisher of those titles.

-- Write SQL here



-- ===========================
-- END OF QUESTIONS
-- ===========================
