WITH Andrey_order AS (
	SELECT pizzeria.name AS pizzeria_name
	FROM person
	JOIN person_order ON person.id = person_order.person_id
	JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	WHERE person.name = 'Andrey'
), Andrey_visits AS (
	SELECT pizzeria.name AS pizzeria_name
	FROM person
	JOIN person_visits ON person.id = person_visits.person_id
	JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
	WHERE person.name = 'Andrey'
)
SELECT pizzeria_name
FROM Andrey_visits
EXCEPT
SELECT pizzeria_name
FROM Andrey_order
ORDER BY pizzeria_name;