-- SQL EXAMINATION PRACTICE – SET E
-- Extracted from the original five-set script.
-- Database: movies
-- MySQL 8.0+

/************************************************************
                  SET 5 – MOVIE BOOKINGS
************************************************************/
CREATE DATABASE IF NOT EXISTS movies;
USE movies;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    movie_title VARCHAR(80),
    genre VARCHAR(40),
    language_name VARCHAR(30)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    movie_id INT,
    customer_name VARCHAR(60),
    booking_date DATE,
    tickets INT,
    total_amount DECIMAL(10,2)
);

INSERT INTO movies VALUES
(31, 'The Last Journey', 'Drama', 'Malayalam'),
(32, 'City Lights', 'Thriller', 'English'),
(33, 'Beyond The Hills', 'Drama', 'Malayalam'),
(34, 'Code Red', 'Action', 'Tamil'),
(35, 'Ocean Story', 'Adventure', 'English'),
(36, 'Hidden Truth', 'Mystery', 'Hindi');

INSERT INTO bookings VALUES
(501, 31, 'Asha', '2026-08-01', 2, 400),
(502, 32, 'Bilal', '2026-08-02', 3, 600),
(503, 31, 'Charan', '2026-08-03', 4, 800),
(504, 33, 'Deepa', '2026-08-04', 2, 400),
(505, 34, 'Eshan', '2026-08-05', 5, 1000),
(506, 35, 'Farah', '2026-08-06', 3, 750),
(507, 32, 'Gokul', '2026-08-07', 1, 200),
(508, 34, 'Hana', '2026-08-08', 2, 400),
(509, NULL, 'Imran', '2026-08-09', 2, 350),
(510, 35, 'Jiya', '2026-08-10', 4, 1000);

-- Q1. Display all information about the movies.
select *from movies;
-- Q2. Add a column named release_year that can store a four-digit year to the movies table.
alter table movies add column release_year varchar(40);
-- Q3. Change the movie_title column so it can store up to 120 characters.
alter table movies modify column movie_title varchar(120);
-- Q4. Change the total amount of booking 507 to 250.
select *from bookings;
 alter table booking change booking_id  507 to 250;
-- Q5. Display movie titles in the Drama or Action genres and in Malayalam or Tamil.
select movie_title,language_name from movies where genre="drama" and "action" and language_name="malayalam" and "tamil";
-- Q6. Find the total, average, highest and lowest booking amount, along with the number of bookings.
select sum(total_amount),avg(total_amount),min(total_amount),count(*)from bookings;
-- Q7. Display the total number of tickets booked for each movie.
select movie_id,sum(tickets) from bookings group by movie_id; 
select movie_id,movie_title from movies where movie_id=31;
select movie_id,movie_title from movies where movie_id=32;
select movie_id,movie_title from movies where movie_id=33;
select movie_id,movie_title from movies where movie_id=34;
select movie_id,movie_title from movies where movie_id=35;

-- Q8. Display the total booking amount for each movie, from the highest amount to the lowest.
select movies. movie_title,count(*)from bookings join movies on movies.movie_id=bookings.movie_id group by movie_title;
-- Q9. Display bookings with more than one ticket, arranged from the highest total amount to the lowest.
select movie_id  from bookings where tickets >1  order by (total_amount) desc;
-- Q10. Display the first four bookings when arranged from the newest booking date to the oldest.
select *from bookings order by booking_date desc limit 4;
-- Q11. Display bookings that do not have a movie assigned.
select *from bookings where movie_id is null;
-- Q12. Display booking IDs and show 'Movie Not Assigned' wherever the movie ID is missing.
select booking_id ,ifnull(movie_id,"movies not assinged")from bookings;
-- Q13. Display movie titles in uppercase and show the number of characters in each title.
-- Q14. Display booking IDs and ticket counts with 'Group Booking' for four or more tickets and 'Regular Booking' otherwise.
-- Q15. Classify bookings as 'High Value' for amounts of 800 or more, 'Medium Value' from 400 to 799, and 'Low Value' below 400.
-- Q16. Create a named temporary result containing bookings with a total amount above 500 and display the booking ID and amount.
-- Q17. Display each booking with its movie title. Show only records that have a matching movie.
-- Q18. Display every movie and its bookings, including movies with no bookings.
-- Q19. Display every booking and the matching movie details, including bookings without a movie assigned.
-- Q20. Display all movies and all bookings in one result, including unmatched records from both tables.
