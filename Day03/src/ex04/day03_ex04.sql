(
  SELECT 
    pizzeria.name AS pizzeria_name 
  FROM 
    person_order 
    JOIN person ON person.id = person_order.person_id 
    JOIN menu ON menu.id = person_order.menu_id 
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id 
  EXCEPT 
  SELECT 
    pizzeria.name 
  FROM 
    person_order 
    JOIN person ON person.id = person_order.person_id 
    JOIN menu ON menu.id = person_order.menu_id 
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id 
  WHERE 
    gender = 'male'
)

UNION

(
  SELECT 
    pizzeria.name AS pizzeria_name 
  FROM 
    person_order 
    JOIN person ON person.id = person_order.person_id 
    JOIN menu ON menu.id = person_order.menu_id 
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id 
  EXCEPT 
  SELECT 
    pizzeria.name 
  FROM 
    person_order 
    JOIN person ON person.id = person_order.person_id 
    JOIN menu ON menu.id = person_order.menu_id 
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id 
  WHERE 
    gender = 'female'
) 
ORDER BY 
  pizzeria_name;