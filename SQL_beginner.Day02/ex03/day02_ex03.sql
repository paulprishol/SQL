WITH day_generator(missing_date) AS (
	SELECT missing_date::DATE
	FROM generate_series('2022-01-01'::DATE, '2022-01-10'::DATE, '1 day') AS missing_date
)
SELECT missing_date
FROM day_generator
LEFT JOIN (
	SELECT visit_date
	FROM person_visits
	WHERE person_id = 1 OR person_id = 2)
ON visit_date = missing_date
WHERE visit_date = missing_date IS NULL
ORDER BY missing_date;