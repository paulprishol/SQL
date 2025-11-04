--session 1
BEGIN;

--session 2
BEGIN;

--session 1
UPDATE pizzeria SET rating = 5.0 WHERE id = 1;

--session 2
UPDATE pizzeria SET rating = 5.0 WHERE id = 2;

--session 1
UPDATE pizzeria SET rating = 5.0 WHERE id = 2;

--session 2
UPDATE pizzeria SET rating = 5.0 WHERE id = 1;
--ОШИБКА:  обнаружена взаимоблокировка

--session 1
COMMIT;

--session 2
COMMIT;
--ROLLBACK