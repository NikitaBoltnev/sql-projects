SELECT 
  m1.pizza_name, 
  p1.name AS pizzeria_name1, 
  p2.name AS pizzeria_name_2, 
  m1.price 
FROM 
  menu AS m1 
  JOIN menu AS m2 ON m2.price = m1.price 
  AND m2.pizza_name = m1.pizza_name 
  JOIN pizzeria AS p1 ON p1.id = m1.pizzeria_id 
  JOIN pizzeria AS p2 ON p2.id = m2.pizzeria_id 
WHERE 
  m1.pizzeria_id < m2.pizzeria_id 
ORDER BY 
  pizza_name;
