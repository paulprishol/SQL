WITH piz_and_per AS (SELECT DISTINCT pizzeria.name AS pizzeria_name, gender
	FROM person_order
	JOIN menu ON person_order.menu_id = menu.id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	JOIN person ON person.id = person_order.person_id
)
(SELECT DISTINCT pizzeria_name
FROM piz_and_per
WHERE gender = 'female'
EXCEPT
SELECT DISTINCT pizzeria_name
FROM piz_and_per
WHERE gender = 'male')
UNION
(SELECT DISTINCT pizzeria_name
FROM piz_and_per
WHERE gender = 'male'
EXCEPT
SELECT DISTINCT pizzeria_name
FROM piz_and_per
WHERE gender = 'female')
ORDER BY pizzeria_name;