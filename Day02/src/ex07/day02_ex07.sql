WITH dmitriy_visits AS
  (SELECT pizzeria_id
   FROM person_visits
   JOIN person ON person.id = person_visits.person_id
   WHERE person_visits.visit_date = '2022-01-08'
     AND person.name = 'Dmitriy')
     
SELECT name AS pizzeria_name
FROM pizzeria
JOIN dmitriy_visits ON dmitriy_visits.pizzeria_id = pizzeria.id
JOIN menu ON menu.pizzeria_id = pizzeria.id
WHERE menu.price < 800;