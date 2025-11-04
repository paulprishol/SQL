WITH forgotten_id(menu_id) AS (
	SELECT menu.id AS menu_id FROM menu
	EXCEPT
	SELECT menu_id FROM person_order
	ORDER BY menu_id
) SELECT pizza_name, price, pizzeria.name AS pizzeria_name 
FROM menu
JOIN forgotten_id ON menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
ORDER BY pizza_name, price;