-- 1) Find the first_name of all actors whose last_name is 'CHASE'. (Instead of using WHERE directly, find the actor_id of the actor in a subquery and then use it in the main query.)
SELECT
    first_name,
    last_name
FROM
    actor
WHERE actor_id IN (SELECT actor_id FROM actor WHERE last_name = 'CHASE');

-- OR

SELECT
    first_name,
    last_name
FROM
    actor
WHERE
last_name = 'CHASE';

-- OR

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

-- 11) Create the following table in a subquery: rental_rate and rating for all films. Then, in the main query, calculate the average rental_rate for all films present in that derived table.
SELECT
    AVG(T1.rental_rate) AS average_rental_rate
FROM
    (SELECT rental_rate, rating FROM film) AS T1;

-- 12) (Without JOIN) Find the last names of actors who have appeared in more than 40 films. (Note: Count the number of films for each actor in the subquery, and filter in the main query.)
SELECT
    A.last_name
FROM
    actor AS A
WHERE
    A.actor_id IN (
        SELECT
            actor_id
        FROM
            film_actor
        GROUP BY
            actor_id
        HAVING
            COUNT(film_id) > 40
    );

-- 13) Show the last names of all actors who have appeared in more than 40 films, along with the exact number of films they have acted in.
SELECT
    A.last_name,
    FA_Count.film_count
FROM
    actor AS A
JOIN
    (
        SELECT
            actor_id,
            COUNT(film_id) AS film_count
        FROM
            film_actor
        GROUP BY
            actor_id
        HAVING
            COUNT(film_id) > 40
    ) AS FA_Count
ON
    A.actor_id = FA_Count.actor_id
ORDER BY
    FA_Count.film_count DESC;

-- 14) Find the titles and lengths of movies whose length is greater than the average length of movies released in each year.
SELECT
    title,
    length
FROM
    film
WHERE
    length > ALL (
        SELECT
            AVG(length) max_length_per_every_year
        FROM
            film
        GROUP BY
            release_year
    );

-- 15) Use a subquery to calculate the number of films for each actor. Then, in the outer query, display the last name and the number of films for the 10 actors who have acted in the most films.
SELECT
    A.last_name,
    FA_Count.film_count
FROM
    actor AS A
JOIN
    (
        SELECT
            actor_id,
            COUNT(film_id) AS film_count
        FROM
            film_actor
        GROUP BY
            actor_id
    ) AS FA_Count
ON
    A.actor_id = FA_Count.actor_id
ORDER BY
    FA_Count.film_count DESC
LIMIT 10;

-- 16) Display the title of each film along with the total number of actors who appeared in that film, in a new column.
SELECT
    F.title,
    ActorCounts.total_actors
FROM
    film AS F
JOIN
    (
        SELECT
            film_id,
            COUNT(actor_id) AS total_actors
        FROM
            film_actor
        GROUP BY
            film_id
    ) AS ActorCounts
    ON F.film_id = ActorCounts.film_id

-- OR

    SELECT
    F.title,
    COUNT(FA.actor_id) AS total_actors
FROM
    film AS F
INNER JOIN
    film_actor AS FA ON F.film_id = FA.film_id
GROUP BY
    F.film_id, F.title;

-- 17) Show each actor's first name and last name and the total number of films in which that actor has appeared.
SELECT
    A.first_name,
    A.last_name,
    FA_Count.film_count AS film_count
FROM
    actor AS A
JOIN
    (
        SELECT
            actor_id,
            COUNT(film_id) AS film_count
        FROM
            film_actor
        GROUP BY
            actor_id
    ) AS FA_COUNT
    ON A.actor_id = FA_Count.actor_id;

-- OR

SELECT
    A.first_name,
    A.last_name,
    COUNT(FA_Count.film_id) AS film_count
FROM
    actor AS A
INNER JOIN
    film_actor AS FA_Count ON A.actor_id = FA_Count.actor_id
GROUP BY
    A.first_name,
    A.last_name;

-- 18) Display the title and rental rate of each film, and in a third column, include the average rental rate across all films (for comparison).
SELECT
    title,
    rental_rate,
    (
        SELECT 
            AVG(rental_rate) 
        FROM 
            film
    ) AS overall_average_rental_rate
FROM
    film;

-- 19) Find movie titles in which more than 5 actors have appeared.
SELECT
    F.title,
    (
        SELECT
            COUNT(FA.actor_id)
        FROM
            film_actor AS FA
        WHERE
            FA.film_id = F.film_id
    ) AS number_of_actors
FROM
    film AS F
WHERE
    (
        SELECT
            COUNT(FA.actor_id)
        FROM
            film_actor AS FA
        WHERE
            FA.film_id = F.film_id
    ) > 5;

-- OR

SELECT
    title,
    A_Count.number_of_actors
FROM
    film AS F
INNER JOIN
    (
        SELECT
            film_id,
            COUNT(actor_id) AS number_of_actors
        FROM
            film_actor AS FA
        GROUP BY
            film_id
        HAVING
            COUNT(actor_id) > 5
    ) AS A_Count ON F.film_id = A_Count.film_id
    ORDER BY A_Count.number_of_actors;

-- 20) Find the first name and last names of actors who have appeared in movies longer than 170 minutes. (Use a subquery for film_id.)
SELECT DISTINCT
    A.first_name,
    A.last_name
FROM
    actor AS A
INNER JOIN
    film_actor AS FA ON A.actor_id = FA.actor_id
WHERE
    FA.film_id IN ( -- زیرکوئری: شناسه‌های فیلم‌های طولانی را پیدا کن
        SELECT
            film_id
        FROM
            film
        WHERE
            length > 170
    );

-- OR

SELECT
    first_name,
    last_name,
    F.length
FROM
    actor AS A
INNER JOIN
    film_actor AS FA ON A.actor_id = FA.actor_id
INNER JOIN
    (
        SELECT
            film_id,
            length
        FROM
            film
        WHERE
            length > 170
    ) AS F
 ORDER BY F.length DESC;

-- 21) Find movie titles in which no actor with the last name 'SMITH' has appeared.
SELECT
    title
FROM
    film
WHERE
    film_id NOT IN
        (
            SELECT
                FA.film_id
            FROM
                film_actor AS FA
            INNER JOIN
                actor AS A ON FA.actor_id = A.actor_id
            WHERE
                A.last_name = 'SMITH'
        );

-- OR

SELECT
    title
FROM
    film
WHERE
    film_id IN
        (
            SELECT
                FA.film_id
            FROM
                film_actor AS FA
            INNER JOIN
                actor AS A ON FA.actor_id = A.actor_id
            WHERE
                A.last_name != 'SMITH'
        );

-- OR

SELECT
    F.title
FROM
    film AS F
WHERE
    NOT EXISTS
        (
            SELECT
                1
            FROM
                film_actor AS FA
            INNER JOIN
                actor AS A ON FA.actor_id = A.actor_id
            WHERE
                FA.film_id = F.film_id  -- ارتباط زیرکوئری با کوئری بیرونی
                AND A.last_name = 'SMITH'
        );

-- 22) Find the title of the movie that has the greatest number of actors. (Movies with the highest number of unique actors.)
SELECT
    F.title,
    COUNT(FA.actor_id) AS actor_count
FROM
    film AS F
INNER JOIN
    film_actor AS FA ON F.film_id = FA.film_id
GROUP BY
    F.film_id, F.title
ORDER BY
    COUNT(FA.actor_id) DESC
LIMIT
    1;

-- OR

SELECT
    title
FROM
    film
WHERE
    film_id IN (
        SELECT
            film_id
        FROM
            film_actor
        GROUP BY
            film_id
        HAVING
            COUNT(actor_id) = (
                SELECT
                    MAX(actor_count)
                FROM (
                    SELECT
                        COUNT(actor_id) AS actor_count
                    FROM
                        film_actor
                    GROUP BY
                        film_id
                ) AS T
            )
    );
-- 23) Find the first name and last names of actors who have acted in exactly one movie.
-- ***
SELECT
    last_name,
    first_name
FROM
    actor
WHERE
    actor_id IN (
        SELECT
            actor_id
        FROM
            film_actor
        GROUP BY
            actor_id
        HAVING
            COUNT(film_id) = 1
    );

-- 24) Find movie titles whose replacement cost is higher than that of every (ALL) movie with a 'G' rating.
SELECT
    title
FROM
    film
WHERE
    replacement_cost > ALL
        (
            SELECT
                replacement_cost
            FROM
                film
            WHERE
                rating = 'G'
        );

-- 25) For each rating, count the number of movies whose length is less than the average length of all movies.
SELECT
    rating,
    COUNT(film_id)
FROM
    film
WHERE
    length <
        (
            SELECT
                AVG(length)
            FROM
                film
        )
GROUP BY
    rating;

-- 26) Select movie titles where none of the actors have the last name 'DAVIS'.
SELECT
    F.title
FROM
    film AS F
WHERE
    F.film_id NOT IN
    (
        SELECT
            FA.film_id
        FROM
            film_actor AS FA
        INNER JOIN
            actor AS A ON FA.actor_id = A.actor_id
        WHERE
            A.last_name = 'DAVIS'
    );

-- 27) Find languages for which no movies have been recorded.
 SELECT
    name
FROM
    language
 WHERE
    language_id NOT IN
        (
            SELECT
                DISTINCT language_id
            FROM
                film
        );
