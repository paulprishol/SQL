SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
JOIN person_visits ON pizzeria.id = person_visits.pizzeria_id
JOIN person ON person_visits.person_id = person.id
WHERE person_visits.pizzeria_id IS NOT NULL
GROUP BY pizzeria.name
HAVING COUNT(CASE WHEN person.gender = 'female' THEN 1 END) !=
       COUNT(CASE WHEN person.gender = 'male' THEN 1 END)
ORDER BY pizzeria_name;