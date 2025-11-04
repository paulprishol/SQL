SELECT
	address,
	pizzeria.name AS name, 
	COUNT (pizzeria.name) AS count_of_orders
FROM person
JOIN person_order ON person_id = person.id
JOIN menu ON menu_id = menu.id
JOIN pizzeria ON pizzeria_id = pizzeria.id
GROUP BY address, pizzeria.name
ORDER BY address, name;