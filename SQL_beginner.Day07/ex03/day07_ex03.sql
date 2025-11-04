WITH visit_counts AS (
	SELECT DISTINCT
		pizzeria.name,
		COUNT (*) OVER (PARTITION BY pizzeria_id) AS count,
		'visit' AS action_type
	FROM pizzeria
	JOIN person_visits ON person_visits.pizzeria_id = pizzeria.id
	ORDER BY count DESC
), order_counts AS (
	SELECT DISTINCT 
		pizzeria.name,
		COUNT (*) OVER (PARTITION BY pizzeria_id) AS count,
		'order' AS action_type
	FROM pizzeria
	JOIN menu ON menu.pizzeria_id = pizzeria.id
	JOIN person_order ON menu.id = person_order.menu_id
	ORDER BY count DESC
), fj_total_counts AS (
	SELECT 
		visit_counts.name AS name,
		visit_counts.count AS v_count,
		order_counts.count AS o_count,
		visit_counts.count + order_counts.count AS total_count
	FROM visit_counts
	FULL JOIN order_counts ON visit_counts.name = order_counts.name
)
SELECT name, 
	CASE
	WHEN v_count IS NULL AND o_count IS NOT NULL THEN o_count
	WHEN o_count IS NULL AND v_count IS NOT NULL THEN v_count
	ELSE total_count
	END AS total_count
FROM fj_total_counts
ORDER BY total_count DESC, name ASC;