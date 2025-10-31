--session 1
SHOW TRANSACTION ISOLATION LEVEL;
--session 2
SHOW TRANSACTION ISOLATION LEVEL;
--session 1
BEGIN;
--session 2
BEGIN;
--session 1
UPDATE pizzeria SET rating = 1 WHERE id = 1;
--session 2
UPDATE pizzeria SET rating = 1 WHERE id = 2;
--session 1
UPDATE pizzeria SET rating = 1 WHERE id = 2;
--session 2
UPDATE pizzeria SET rating = 1 WHERE id = 1;
--session 1
COMMIT;
--session 2
COMMIT;
--session 1
SELECT * FROM pizzeria;
--session 2
SELECT * FROM pizzeria;