-- 1) Display the title and replacement_cost of each film. Also, in a third column, calculate and show the maximum replacement_cost among all films.
SELECT
    title,
    replacement_cost,
    (
        SELECT
            MAX(replacement_cost)
        FROM
            film
    ) AS max_replacement_cost
FROM
    film;

-- 2) Select the title and length of each film. In the third column, display the shortest (minimum) film length across the entire database.
SELECT
    title,
    length,
    (
        SELECT
            MIN(length)
        FROM
            film
    ) AS min_length
FROM
    film;

-- 3) Display the first_name and last_name of each actor. In the third column, calculate and show the total number of actors registered in the actor table.
SELECT
    first_name,
    last_name,
    (
        SELECT
            COUNT(actor_id)
        FROM
            actor
    ) AS actor_count
FROM
    actor;

-- 4) Select the title and rental_rate of films whose rating is 'PG-13'. In the third column, display the average rental_rate of all films (without any filter).
SELECT
    title,
    rental_rate,
    (
        SELECT
            AVG(rental_rate)
        FROM
            film
    ) AS average_rental_rate
FROM
    film
WHERE
    rating = 'PG-13';

-- 5) Display the title and replacement_cost of each film. In the third column, calculate and show the sum (SUM) of the replacement_cost for all films.
SELECT
    title,
    replacement_cost,
    (
        SELECT
            SUM(replacement_cost)
        FROM
            film
    ) AS total_replacement_cost
FROM
    film;

-- 6) Select the first_name and last_name of all actors. In the third column, display the first_name of the actor whose actor_id is 100.
SELECT
    first_name,
    last_name,
    (
        SELECT
            first_name
        FROM
            actor
        WHERE
            actor_id = 100
    ) AS actor_id_100_first_name
FROM
    actor;

-- 7) Select the title and length of all films. In the third column, display the length of the film titled 'ACADEMY DINOSAUR'.
SELECT
    title,
    length,
    (
        SELECT
            length
        FROM
            film
        WHERE
            title='ACADEMY DINOSAUR'
    ) AS academy_dinosaur_length
FROM
    film;

-- 8) For each film, display its title. In a second column, calculate the total number of films present in the film table.
SELECT
    title,
    (
        SELECT
            COUNT(film_id)
        FROM
            film
    ) AS film_count
FROM
    film;

-- 9) Select the titles of films released in the year 2006. In the third column, display the minimum rental_rate among all films in the database.
SELECT
    title,
    (
        SELECT
            MIN(rental_rate)
        FROM
            film
    ) AS min_rental_rate
FROM
    film
WHERE
    release_year = '2006';

-- 10) Select the title and replacement_cost of all films whose replacement_cost is greater than the average replacement_cost of all films. Additionally, include a new column showing the overall average replacement_cost for reference and comparison.
SELECT
    title,
    replacement_cost,
    (
        SELECT
            AVG(replacement_cost)
        FROM
            film
    ) AS avg_replacement_cost
FROM
    film
WHERE
    replacement_cost >
        (
            SELECT
                AVG(replacement_cost)
            FROM
                film
        );

-- 11) Display the title and length of each film. In a third column, calculate and show the ratio of each film's length to the average length of all films.
-- WRONG WAY
SELECT
    title,
    length,
    (
        SELECT
            length / AVG(F.length)
        FROM
            film
    )
FROM
    film;
-- CORRECT WAY
SELECT
    title,
    length,
    length / 
        (
            SELECT
                AVG(length)
            FROM
                film
        ) AS length_raito_to_average
FROM
    film;

-- 12) Select the title and replacement_cost of each film. In the third column, calculate the total replacement cost of all films. Then, round this total to the nearest integer using the ROUND() function and display it alongside each row.
SELECT
    title,
    replacement_cost,
    ROUND(
        (
            SELECT
                SUM(replacement_cost)
            FROM
                film
        )
    ) AS rounded
FROM
    film;

-- 13) Display the title of each film. In the second column, calculate the total number of films.
        -- In the third column, divide 100 by this total count (**** to find each film’s percentage share—though it will be a constant value ****) and show the result.
SELECT
    title,
    (
        SELECT 
            COUNT(film_id) 
        FROM 
            film
    ) AS total_films,
    100 / (
        SELECT 
            COUNT(film_id) 
        FROM 
            film
    ) AS one_percent_share
FROM
    film;

-- 14) Select the title of each film. In the second column, display the last_update date of the film with the shortest length. (Hint: you’ll need a subquery and a WHERE clause to find the film with the minimum length.)
SELECT 
    title,
    last_update,
    (
        SELECT
            last_update 
        FROM
            film 
        ORDER BY
            length ASC 
        LIMIT
            1
     ) AS shortest_film_last_update
FROM film;

-- for confirm last update is 02/15/2006
SELECT
    DISTINCT last_update
FROM
    film;

-- 15) Display the title and rental_rate of each film. In the third column, calculate and show the difference between each film’s rental rate and the cheapest (MIN) rental rate in the table.
-- **** GOOOOOOOOOOOOOOOOOOOOOOOOOD FOR VIDEO
SELECT
    title,
    rental_rate,
    rental_rate - 
    (
        SELECT
            MIN(rental_rate)
        FROM
            film
    ) AS difference_from_minـrate
FROM
    film;

-- 16) Display the title and length of each film. In the third column, find the maximum film length, divide it by 60,
        -- and then use the CEIL() function to round up to the nearest integer to display the maximum film duration in hours.
SELECT
    title,
    length,
    (
        SELECT
            CEIL(MAX(length) / 60)
        FROM
            film
    ) AS max_length_hours_ceiled
FROM
    film;

-- 17) Display the title and replacement_cost of each film. In the third column, calculate the total (SUM) replacement cost of all films, then compute and display the natural logarithm (LOG()) of this sum.
SELECT
    title,
    replacement_cost,
    (
        SELECT
            LOG(SUM(replacement_cost))
        FROM
            film
    ) AS log_of_total_replacement_cost
FROM
    film;

-- 18) Display the title and rental_rate of each film. In the third column, calculate and show the sine (SIN()) of the rental rate of the film with the highest (MAX) rental rate.

-- 19) Display the first name and last name of each actor. In the third column, calculate the total number of actors, then compute and display the square root (SQRT()) of this total count.
