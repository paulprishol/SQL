INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date) VALUES (
	(SELECT MAX(id) + 1 FROM person_visits),
	(SELECT person.id FROM person WHERE name = 'Dmitriy'),
	(SELECT menu.pizzeria_id FROM menu
	JOIN pizzeria ON menu.pizzeria_id = pizzeria.id AND pizzeria.name != 'Papa Johns'
	WHERE price < 800 LIMIT 1),
	'2022-01-08');

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;