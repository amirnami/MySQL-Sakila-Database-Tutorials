-- Select all rows from the actor table and order the results by the actor's last name in descending order (DESC).
SELECT *
FROM
    actor
ORDER BY
    last_name DESC;

-- Select the title and release_year of all films whose length is exactly 90 minutes.
SELECT
    title,
    release_year,
    length
FROM
    film
WHERE
    length = 90;

-- Select the first 10 films from the film table and display only their titles (without any specific order).
SELECT
    title
FROM
    film
LIMIT 10;

-- Select the title and rental_rate of the 5 films with the lowest rental rates. (Note: Order by rental_rate in ascending order.) 
SELECT
 	title,
 	rental_rate
FROM
 	film
ORDER BY rental_rate ASC
LIMIT 5;

-- Generate a list of all distinct release_years from the film table, ensuring duplicate years are removed.
SELECT
    DISTINCT release_year
FROM
    film;

-- Select the title and length of films whose length is greater than 120 minutes and whose rental rate is $4.99.
SELECT
    title,
    length,
    rental_rate
FROM film
WHERE length > 120 AND rental_rate = 4.99;

-- Select the title, length, and rating of films whose rating is 'G' or whose length is less than 50 minutes.
SELECT
    title,
    length,
    rating
FROM film
WHERE rating = 'G' OR length < 50;

-- Select the last_name and first_name of all actors, ordering first by last_name in ascending order (ASC), and then by first_name in descending order (DESC) for actors with the same last_name.
SELECT 
    last_name, 
    first_name
FROM 
    actor
ORDER BY 
    last_name ASC, 
    first_name DESC;
