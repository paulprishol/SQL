CREATE TABLE nodes (
  point1 VARCHAR(1),
  point2 VARCHAR(1),
  cost INT
);

INSERT INTO nodes (point1, point2, cost) VALUES
  ('a', 'b', 10),
  ('a', 'c', 15),
  ('a', 'd', 20),
  ('b', 'a', 10),
  ('b', 'c', 35),
  ('b', 'd', 25),
  ('c', 'a', 15),
  ('c', 'b', 35),
  ('c', 'd', 30),
  ('d', 'a', 20),
  ('d', 'b', 25),
  ('d', 'c', 30);

WITH RECURSIVE r(point1, point2, total_cost, tour, node_count) AS (
	SELECT point1, point2, 0 AS total_cost, CONCAT(point1) AS tour, 1 AS node_count
	FROM nodes
	WHERE point1 = 'a'
	UNION ALL
	SELECT nodes.point1, nodes.point2,
		nodes.cost + r.total_cost AS total_cost,
		CONCAT(r.tour, ',', nodes.point1) AS tour,
		r.node_count + 1
	FROM nodes
	JOIN r ON r.point1 = nodes.point2 AND r.point2 != nodes.point1
	WHERE (node_count < 4 AND nodes.point1 != 'a')
	OR (nodes.point1 = 'a' AND node_count = 4)
)
SELECT DISTINCT total_cost, CONCAT('{', tour, '}') AS tour
FROM r
WHERE node_count = 5 AND total_cost = (
	SELECT MIN(total_cost) FROM r
	WHERE node_count = 5
)
ORDER BY total_cost, tour;