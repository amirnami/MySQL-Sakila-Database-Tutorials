-- 1) Find languages for which no movies have been recorded.
SELECT
    DISTINCT l.name AS "Language_Name"
FROM
    language AS l
LEFT JOIN
    film AS f ON l.language_id = f.language_id
WHERE
    f.language_id IS NULL;

-- 2) 
