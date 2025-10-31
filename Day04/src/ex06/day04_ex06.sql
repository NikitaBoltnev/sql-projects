CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS 
SELECT 
  p.name AS pizzeria_name 
FROM 
  pizzeria p 
  JOIN person_visits pv ON pv.pizzeria_id = p.id 
  JOIN person ON person.id = pv.person_id 
  JOIN menu m ON m.pizzeria_id = p.id 
WHERE 
  pv.visit_date = '2022-01-08' 
  AND person.name = 'Dmitriy' 
  AND m.price < 800;
