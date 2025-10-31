WITH unordered_menu_ids AS (
  SELECT 
    id AS menu_id 
  FROM 
    menu 

  EXCEPT 
  
  SELECT 
    menu_id 
  FROM 
    person_order
) 


SELECT 
  pizza_name, 
  price, 
  pizzeria.name AS pizzeria_name 
FROM 
  menu 
  JOIN pizzeria ON pizzeria.id = menu.pizzeria_id 
WHERE 
  menu.id IN (
    SELECT 
      menu_id 
    FROM 
      unordered_menu_ids
  ) 
ORDER BY 
  pizza_name, 
  price;
