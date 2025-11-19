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
