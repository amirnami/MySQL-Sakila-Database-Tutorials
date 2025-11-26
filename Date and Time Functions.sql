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

-- 7) 
