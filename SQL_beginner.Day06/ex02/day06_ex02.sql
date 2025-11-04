SELECT 
	person.name AS name,
	pizza_name,
	price,
	(price - price * (discount / 100))::INT AS discount_price,
	pizzeria.name AS pizzeria_name
FROM person_order
JOIN person ON person.id = person_order.person_id
JOIN menu ON menu.id = person_order.menu_id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
JOIN person_discounts ON person_order.person_id = person_discounts.person_id 
	AND menu.pizzeria_id = person_discounts.pizzeria_id
ORDER BY name, pizza_name;