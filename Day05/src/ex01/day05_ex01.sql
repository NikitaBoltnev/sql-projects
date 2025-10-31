SET enable_seqscan = OFF;

EXPLAIN ANALYZE 
SELECT 
  m.pizza_name, 
  pizzeria.name AS pizzeria_name 
FROM 
  menu m
  JOIN pizzeria on m.pizzeria_id = pizzeria.id;

SET enable_seqscan = ON;