SELECT name
FROM person
JOIN
  (SELECT person_id
   FROM person_order
   JOIN menu ON menu.id = person_order.menu_id
   WHERE menu.pizza_name IN ('pepperoni pizza', 
        'mushroom pizza')) AS target_orders ON target_orders.person_id = person.id
WHERE gender = 'male'
  AND address IN ('Moscow', 'Samara')
ORDER BY name DESC;