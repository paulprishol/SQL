SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT pizza_name, pizzeria.name AS pizzeria_name
FROM menu, pizzeria
WHERE pizzeria.id = menu.pizzeria_id;