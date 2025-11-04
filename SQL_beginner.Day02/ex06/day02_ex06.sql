WITH cte_order(person_name, menu_id) AS (
	SELECT name, menu_id
	FROM person_order
	JOIN person ON person_id = person.id
	WHERE name IN ('Anna', 'Denis')
)
SELECT pizza_name, pizzeria.name AS pizzeria_name
FROM menu
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
JOIN cte_order ON menu_id = menu.id
ORDER BY pizza_name, pizzeria_name;