-- 1) How many films are there in total in the film table?
SELECT
    COUNT(*)
FROM
    film;

-- 2) What is the average length of all films?
SELECT
    AVG(length)
FROM
    film;

-- 3) What is the highest replacement cost among all films?
SELECT
    MAX(replacement_cost)
FROM
    film;

-- 4) What is the shortest rental duration (in days) among all films?
SELECT
    MIN(rental_duration)
FROM
    film;

-- 5) What is the total replacement cost of all films in the film table?
SELECT
    SUM(replacement_cost)
FROM
    film;

-- 6) Group and display the number of movies according to each rating.
SELECT
    rating,
    COUNT(film_id) AS TotalRating
FROM film
GROUP BY
    rating;

-- 7) Calculate the average length of films for each release year. For each rating, find the most expensive film by calculating the highest replacement cost.
SELECT
    release_year,
    AVG(length) AS AverageLength
FROM
    film
GROUP BY
    release_year;

-- 8) Calculate the highest replacement cost for each score (rating).
SELECT
    rating,
    MAX(replacement_cost) AS MaximumReplacementCost
FROM
    film
GROUP BY
    rating;

-- 9) Group and display the minimum rental rate (rental_rate) by each rental duration (rental_duration).
SELECT
    rental_duration,
    MIN(rental_rate) AS MinRentalRate
FROM
    film
GROUP BY
    rental_duration;

-- 10) Count the number of actors who have the same last name.
SELECT
    last_name,
    COUNT(last_name) AS NumberOfActors
FROM
    actor
GROUP by
    last_name
ORDER BY
    last_name DESC;

-- 11) Find ratings that have more than 200 films in that group. (Note: Use COUNT and HAVING.)
SELECT
    rating,
    COUNT(film_id) AS number_of_films
FROM
    film
GROUP BY
    rating
HAVING
    COUNT(film_id) > 200;

-- 12) Find rental durations where the average length of films in that group exceeds 115 minutes.
SELECT
    rental_duration,
    AVG(length) AS average_length
FROM
    film
GROUP BY
    rental_duration
HAVING
    AVG(length) > 115;

-- 13) Find release years in which fewer than 50 films were released.
SELECT
    release_year,
    COUNT(film_id) AS number_of_films
FROM film
GROUP BY
    release_year
HAVING
    COUNT(film_id) < 50;

-- 14) Find ratings where the total replacement cost of films in that group is less than $6,000.
SELECT
    rating,
    SUM(replacement_cost) AS total_replacement_cost
FROM film
GROUP BY
    rating
HAVING
    SUM(replacement_cost) < 6000;

-- 15) Find rental durations where at least one film has a rental rate of $4.99 in that group. (This question does not require a specific aggregate function in HAVING, but for practice, it is better to use one.)
SELECT
    rental_duration,
    COUNT(film_id) AS number_of_films
FROM film
WHERE
    rental_rate = 4.99
GROUP BY
    rental_duration;
-- OR
SELECT
    rental_duration,
    COUNT(film_id) AS number_of_films
FROM film
WHERE
    rental_rate = 4.99
GROUP BY
    rental_duration
HAVING
    COUNT(film_id) >= 1;

-- 16) Find the rental durations during which the number of films with a rental rate of $4.99 exceeds 70.
SELECT
    rental_duration,
    COUNT(film_id) AS number_of_films
FROM film
WHERE
    rental_rate = 4.99
GROUP BY
    rental_duration
HAVING
    COUNT(film_id) > 70;

-- 17) Find ratings where there are more than 100 films with a duration of less than 120 minutes.
SELECT
    rating,
    COUNT(film_id) AS number_of_films
FROM film
WHERE
    length < 120
GROUP BY
    rating
HAVING
    COUNT(film_id) > 100;

-- 18) Select ratings where the average rental rate is greater than $3.50. Order the results by average in descending order (DESC).
SELECT
    rating,
    AVG(rental_rate) AS average_rental_rate
FROM film
GROUP BY
    rating
HAVING
    AVG(rental_rate) > 3.50
ORDER BY
    average_rental_rate DESC;

-- 19) Find rental durations where the maximum film length exceeds 180 minutes and the average film length is less than 125 minutes.
SELECT
    rental_duration,
    MAX(length) AS max_length,
    AVG(length) AS avg_length
FROM film
GROUP BY
    rental_duration
HAVING
   max_length > 180 AND avg_length < 125;

-- 20) Find release years where the number of films exceeds 70. Order the results by the number of films in ascending order (ASC).
SELECT
    release_year,
    COUNT(film_id) AS number_of_films
FROM film
GROUP BY
    release_year
HAVING
   COUNT(film_id) > 70
ORDER BY
    number_of_films ASC;

-- 21) Find ratings where the number of films (only films with a duration greater than 60 minutes) exceeds 150.
SELECT
    rating,
    COUNT(film_id) AS number_of_films
FROM film
WHERE length > 60
GROUP BY
    rating
HAVING
   COUNT(film_id) > 150;

-- 22) Determine the language that has the largest number of associated films in the database. The result should display the language name and the total count of films.
SELECT
    l.name AS language_name,
    COUNT(f.film_id) AS film_count
FROM
    language AS l
JOIN
    film AS f ON l.language_id = f.language_id
GROUP BY
    l.language_id, l.name
ORDER BY
    film_count DESC
LIMIT 1;
