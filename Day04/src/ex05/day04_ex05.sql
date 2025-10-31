CREATE VIEW v_price_with_discount AS 
SELECT 
  person.name, 
  menu.pizza_name, 
  menu.price, 
  CAST (
    menu.price - menu.price * 0.1 AS INTEGER
  ) AS discount_price 
FROM 
  person_order 
  JOIN menu ON menu.id = person_order.menu_id 
  JOIN person ON person.id = person_order.person_id 
ORDER BY 
  person.name, 
  menu.pizza_name;
