-- 1) Select all rows from the actor table and order the results by the actor's last name in descending order (DESC).
SELECT *
FROM
    actor
ORDER BY
    last_name DESC;

-- 2) Select the title and release_year of all films whose length is exactly 90 minutes.
SELECT
    title,
    release_year,
    length
FROM
    film
WHERE
    length = 90;

-- 3) Select the first 10 films from the film table and display only their titles (without any specific order).
SELECT
    title
FROM
    film
LIMIT 10;

-- 4) Select the title and rental_rate of the 5 films with the lowest rental rates. (Note: Order by rental_rate in ascending order.) 
SELECT
 	title,
 	rental_rate
FROM
 	film
ORDER BY rental_rate ASC
LIMIT 5;

-- 5) Generate a list of all distinct release_years from the film table, ensuring duplicate years are removed.
SELECT
    DISTINCT release_year
FROM
    film;

-- 6) Select the title and length of films whose length is greater than 120 minutes and whose rental rate is $4.99.
SELECT
    title,
    length,
    rental_rate
FROM film
WHERE length > 120 AND rental_rate = 4.99;

-- 7) Select the title, length, and rating of films whose rating is 'G' or whose length is less than 50 minutes.
SELECT
    title,
    length,
    rating
FROM film
WHERE rating = 'G' OR length < 50;

-- 8) Select the last_name and first_name of all actors, ordering first by last_name in ascending order (ASC), and then by first_name in descending order (DESC) for actors with the same last_name.
-- NOTE: If two or more actors have the same last name, their order is determined by their first names in descending alphabetical order (Z to A).
SELECT 
    last_name, 
    first_name
FROM 
    actor
ORDER BY 
    last_name ASC, 
    first_name DESC;

-- 9) Select the title and replacement_cost of films whose replacement cost is between $19.99 and $24.99, and order the results by replacement_cost in descending order (DESC).
SELECT
    title,
    replacement_cost
FROM film
WHERE replacement_cost BETWEEN 19.99 AND 24.99
ORDER BY replacement_cost DESC;

-- 10) Select the first film that has a rating of 'PG-13' or a rental_duration of 7 days, and display only its title and rating.
SELECT
    title,
    rating
FROM film
WHERE rating = 'PG-13' OR rental_duration = '7'

-- 11) Select the (first) film with the longest length. Display its title and length.
SELECT
    title,
    length
FROM
    film
ORDER BY
    length DESC
LIMIT 1;

-- 12) Select all distinct release years for films whose rating is not 'NC-17'.
SELECT
    DISTINCT release_year
FROM
    film
WHERE
    rating != 'NC-17';

-- 13) Select all information about movies whose duration is longer than 100 minutes. Order the results first by release_year in ascending order, and then by title in ascending order.
SELECT
    *
FROM
    film
WHERE
    length > 100
ORDER BY 
    release_year ASC,
    title ASC;

-- 14) Select the titles of films whose rating is 'R' and whose rental duration is more than 5 days or whose rental rate is less than $1.00.
SELECT
    title,
    rating,
    rental_duration,
    rental_rate
FROM
    film
WHERE
    rating = 'R' AND (rental_duration > 5 OR rental_rate < 1.00);

-- 15) Select 10 distinct movie titles whose release year is 2006.
SELECT
    DISTINCT title
FROM film
WHERE release_year = '2006'
LIMIT 10;

-- 16) Select the last_name and first_name of actors whose actor_id is less than 10. Order the results first by last_name in descending order (DESC), then by first_name in descending order (DESC).
SELECT
    first_name,
    last_name
FROM
    actor
WHERE actor_id < 10
ORDER BY
    last_name DESC,
    first_name DESC;

-- 17) Select the first 20 rows from the film table where the replacement cost is greater than $20.00. Display all columns.
SELECT 
    *
FROM 
    film
WHERE 
    replacement_cost > 20.00
LIMIT 
    20;

-- 18) Find the first_name of all actors whose last_name is 'CHASE'.
SELECT
    first_name,
    last_name
FROM
    actor
WHERE 
    last_name = 'CHASE';
