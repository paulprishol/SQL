--session 1
SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL REPEATABLE READ;

--session 2
SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL REPEATABLE READ;

--session 1
BEGIN;

--session 2
BEGIN;

--session 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

--session 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

--session 1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

--session 2
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

--session 1
COMMIT;

--session 2
--ОШИБКА:  не удалось сериализовать доступ из-за параллельного изменения
COMMIT;
--ROLLBACK

--session 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--rating: 4

--session 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--rating: 4