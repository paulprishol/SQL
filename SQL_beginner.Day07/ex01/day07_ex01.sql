SELECT DISTINCT
	person.name AS person_id,
	COUNT(*) OVER (PARTITION BY person_visits.person_id) AS count_of_visits
FROM person
JOIN person_visits ON person_visits.person_id = person.id
ORDER BY count_of_visits DESC, person_id ASC
LIMIT 4;