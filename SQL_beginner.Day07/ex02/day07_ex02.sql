WITH visit_counts AS (
	SELECT DISTINCT
		pizzeria.name,
		COUNT (*) OVER (PARTITION BY pizzeria_id) AS count,
		'visit' AS action_type
	FROM pizzeria
	JOIN person_visits ON person_visits.pizzeria_id = pizzeria.id
	ORDER BY count DESC
	LIMIT 3
), order_counts AS (
	SELECT DISTINCT 
		pizzeria.name,
		COUNT (*) OVER (PARTITION BY pizzeria_id) AS count,
		'order' AS action_type
	FROM pizzeria
	JOIN menu ON menu.pizzeria_id = pizzeria.id
	JOIN person_order ON menu.id = person_order.menu_id
	ORDER BY count DESC
	LIMIT 3
)
SELECT * 
FROM visit_counts
UNION
SELECT * 
FROM order_counts
ORDER BY action_type ASC, count DESC;