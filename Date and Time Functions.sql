-- 1) Display all distinct years (DISTINCT YEAR) in which the actor table was updated.
SELECT
    DISTINCT YEAR(last_update)
FROM
    film;

-- 2) Show the day of the week (DAYNAME or DAYOFWEEK) for each updated row in the film_actor table.
SELECT
    CONCAT(DAYNAME(last_update), ' ', DAYOFWEEK(last_update)) AS update_day_info
FROM
    film_actor;

-- OR

SELECT
    last_update, -- Displaying the date itself for clarity
    CONCAT(
        'Day ',
        CASE DAYOFWEEK(last_update)
            WHEN 1 THEN 'Seventh (Sunday)'
            WHEN 2 THEN 'First (Monday)'
            WHEN 3 THEN 'Second (Tuesday)'
            WHEN 4 THEN 'Third (Wednesday)'
            WHEN 5 THEN 'Fourth (Thursday)'
            WHEN 6 THEN 'Fifth (Friday)'
            WHEN 7 THEN 'Sixth (Saturday)'
            ELSE 'Unknown'
        END
    ) AS DayNumberText
FROM
    film_actor;

-- 3) Select the first name and last name of all actors, and display their last_update column as a human-readable string in the format "Day Month, Year" (e.g., "25 November, 2025"). (Use the DATE_FORMAT function.)
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    DATE_FORMAT(last_update, '%d, %M %Y') AS last_update
FROM
    actor;

-- 4) Display the month of update (MONTHNAME or MONTH) for all rows in the film table.
SELECT
    last_update,
    MONTH(last_update) AS month_number,
    MONTHNAME(last_update) AS month_name
FROM
    film;

-- 5) Show the hour (HOUR) of the last_update column in the film table.
SELECT
    last_update, -- TIMESTAMP DATA TYPE
    HOUR(last_update) AS hour
FROM
    film;

-- OR

SELECT
    last_update,
    HOUR(last_update) AS hour,
    TIME(last_update) AS full_time
FROM
    film;

-- 6) Count the number of updates in the actor table grouped by day of the week (DAYOFWEEK or DAYNAME), and sort the results.
SELECT
    DAYOFWEEK(last_update),
    COUNT(last_update) AS last_update_count
FROM
    actor
GROUP BY
    DAYOFWEEK(last_update);

-- OR

SELECT
    DAYNAME(last_update),
    COUNT(last_update) AS last_update_count
FROM
    actor
GROUP BY
    DAYNAME(last_update);

-- 7) Display, for each actor, the current update date (`last_update`) along with a new column showing the date one week after that date. (Use `DATE_ADD`.)
SELECT
    last_update,
    DATE_ADD(last_update, INTERVAL 7 DAY) AS next_week_date
FROM
    actor;

-- 8) For each film, display its update date (`last_update`) along with a new column showing the date three months before that date. (Use `DATE_SUB`.)
SELECT
    last_update,
    DATE_SUB(last_update, INTERVAL 90 DAY) AS three_months_ago
FROM
    actor;

-- OR

-- BETTER AND CORRECT WAY
SELECT
    last_update,
    DATE_SUB(last_update, INTERVAL 3 MONTH) AS three_months_ago
FROM
    actor;

-- 9) Assume today’s date is 2006-05-10. Calculate the number of days between each actor’s `last_update` and this assumed date. (Use `DATEDIFF`.)
SELECT
    last_update,
    DATEDIFF('2006-05-10', last_update) AS days_difference_to_2006
FROM
    actor;

-- 10) Assume the reference time is 08:00:00. For each row in the `film` table, calculate the time difference between the `last_update` time and this reference time. (Use `TIMEDIFF`.)
SELECT
    last_update,
    TIMEDIFF('08:00:00', last_update) AS time_difference_from_8am
FROM
    actor;
