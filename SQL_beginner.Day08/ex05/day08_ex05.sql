--session 1
SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL READ COMMITTED;

--session 2
SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL READ COMMITTED;

--session 1
BEGIN;

--session 2
BEGIN;

--session 1
SELECT SUM(rating) FROM pizzeria;
--rating: 21.9

--session 2
INSERT INTO pizzeria (id, name, rating) VALUES (10, 'Kazan Pizza', 5);
COMMIT;

--session 1
SELECT SUM(rating) FROM pizzeria;
--rating: 26.9
COMMIT;
SELECT SUM(rating) FROM pizzeria;
--rating: 26.9

--session 2
SELECT SUM(rating) FROM pizzeria;
--rating: 26.9