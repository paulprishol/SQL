INSERT INTO menu (id, pizzeria_id, pizza_name, price) VALUES (
	(SELECT MAX(id) + 1 FROM menu),
	(SELECT pizzeria.id FROM pizzeria WHERE name = 'Dominos'),
	'sicilian pizza', 900);