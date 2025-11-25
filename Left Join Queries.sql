-- 1) Find languages for which no movies have been recorded.
SELECT
    DISTINCT L.name AS "Language_Name"
FROM
    language AS L
LEFT JOIN
    film AS F ON L.language_id = F.language_id
WHERE
    F.language_id IS NULL;

-- 2) 
