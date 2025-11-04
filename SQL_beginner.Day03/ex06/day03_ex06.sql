WITH pizza_info AS (
	SELECT menu.id, pizza_name, pizzeria.name AS pizzeria_name, price
	FROM menu
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	ORDER BY pizza_name
)
SELECT pi1.pizza_name, pi1.pizzeria_name AS pizzeria_name_1, pi2.pizzeria_name AS pizzeria_name_2, pi1.price
FROM pizza_info pi1
CROSS JOIN pizza_info pi2
WHERE pi1.price = pi2.price AND pi1.pizza_name = pi2.pizza_name AND pi1.id > pi2.id
ORDER BY pi1.pizza_name