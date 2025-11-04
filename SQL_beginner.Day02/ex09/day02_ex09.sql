SELECT name 
FROM person
JOIN person_order ON person.id = person_id
JOIN menu ON menu_id = menu.id
WHERE gender = 'female' AND pizza_name IN ('cheese pizza', 'pepperoni pizza')
GROUP BY name
HAVING COUNT(name) = 2
ORDER BY name;