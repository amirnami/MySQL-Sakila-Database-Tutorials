-- ) Determine the language that has the largest number of associated films in the database. The result should display the language name and the total count of films.
SELECT
    L.name AS language_name,
    COUNT(F.film_id) AS film_count
FROM
    language AS L
JOIN
    film AS F ON L.language_id = F.language_id
GROUP BY
    L.language_id, L.name
ORDER BY
    film_count DESC
LIMIT 1;
