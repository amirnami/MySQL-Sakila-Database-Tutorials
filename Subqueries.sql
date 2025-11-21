-- 1) Find the first_name of all actors whose last_name is 'CHASE'. (Instead of using WHERE directly, find the actor_id of the actor in a subquery and then use it in the main query.)
SELECT
    first_name,
    last_name
FROM
    actor
WHERE actor_id IN (SELECT actor_id FROM actor WHERE last_name = 'CHASE');

-- Simple version
SELECT
    first_name,
    last_name
FROM
    actor
WHERE
last_name = 'CHASE';

-- Another version
SELECT
    COUNT(actor_id) AS number_of_actors
FROM
    actor
WHERE actor_id IN (SELECT actor_id FROM actor WHERE last_name = 'CHASE');

-- Simple version
SELECT
    COUNT(actor_id) AS number_of_actors
FROM
    actor
WHERE
last_name = 'CHASE';

-- 2) Select the title of all films whose length is greater than the average length of all films.
SELECT
    title,
    length
FROM
    film
WHERE length > (SELECT AVG(length) FROM film);

-- 3) Find the titles of films whose rental_rate equals the highest rental_rate among all films.
SELECT
    title
FROM
    film
WHERE rental_rate = (SELECT MAX(rental_rate) FROM film);

-- 4) Find all information about actors whose actor_id does not exist in the film_actor table.
SELECT
    actor_id,
    first_name,
    last_name
FROM
    actor
WHERE actor_id NOT IN (SELECT actor_id FROM film_actor);

-- 5) Find the first_name and last_name of actors whose actor_id exists in the film_actor table.
SELECT
    first_name,
    last_name
FROM
    actor
WHERE actor_id IN (SELECT actor_id FROM film_actor);

-- 6) Find the titles of films whose length equals the shortest length among films with the same rating.
SELECT
    f1.title,
    f1.rating
FROM
    film AS f1
WHERE
    f1.length IN (
        SELECT
            MIN(f2.length)
        FROM
            film AS f2
        WHERE
            f1.rating = f2.rating
        );

-- 7) Select the title and rating of films whose length equals the shortest length within each rating group. (In other words: find the films that are the shortest in their respective rating groups.)
 SELECT
    title,
    rating,
    length
FROM
    film
WHERE
    length IN (
        SELECT
            MIN(f1.length)
        FROM
            film AS f1
        GROUP BY
            f1.rating
        );

-- 8) Find the titles of films whose rental rate is less than any rental rate of films with an 'R' rating.
SELECT
    title
FROM
    film
WHERE
    rental_rate < ANY (
    SELECT 
        rental_rate
    FROM
        film
    WHERE 
        rating = 'R'
    );

-- 9) Find the titles of films whose length is greater than the length of all films with a 'G' rating.
SELECT
    title
FROM
    film
WHERE
    length > ALL (
    SELECT 
        length
    FROM
        film
    WHERE 
        rating = 'G'
    );

-- 10) Select the titles of films for which at least one actor is recorded in the film_actor table.
SELECT
    title
FROM
    film AS f
WHERE EXISTS (
    SELECT
        1
    FROM
        film_actor AS fa
    WHERE
        fa.film_id = f.film_id
    );
