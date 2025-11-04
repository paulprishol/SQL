SELECT object_name
FROM (
    SELECT name AS object_name, 1 AS queue FROM person
    UNION ALL
    SELECT pizza_name AS object_name, 2 AS queue FROM menu
    ORDER BY queue, object_name
);