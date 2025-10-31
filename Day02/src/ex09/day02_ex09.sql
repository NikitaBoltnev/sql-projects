WITH pepperoni_pizzas AS
  (SELECT id AS pepperoni_id
   FROM menu
   WHERE pizza_name = 'pepperoni pizza'),
     cheese_pizzas AS
  (SELECT id AS cheese_id
   FROM menu
   WHERE pizza_name = 'cheese pizza')
   
SELECT name
FROM person
WHERE gender = 'female'
  AND EXISTS
    (SELECT 1
     FROM person_order
     JOIN pepperoni_pizzas ON pepperoni_pizzas.pepperoni_id = person_order.menu_id
     WHERE person_order.person_id = person.id)
  AND EXISTS
    (SELECT 1
     FROM person_order
     JOIN cheese_pizzas ON cheese_pizzas.cheese_id = person_order.menu_id
     WHERE person_order.person_id = person.id)
ORDER BY name;