UPDATE menu
SET price = (price * 0.9)::REAL
WHERE pizza_name = 'greek pizza';