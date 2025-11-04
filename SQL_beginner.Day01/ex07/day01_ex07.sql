SELECT order_info.order_date, concat(person.name, ' (age:', person.age, ')') AS person_information
FROM (
	SELECT order_date, person_id FROM person_order
) AS order_info
JOIN person ON order_info.person_id = person.id
ORDER BY order_date, person_information;