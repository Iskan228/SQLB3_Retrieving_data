WITH data AS (
  SELECT p.name, m.pizza_name FROM person p
  JOIN person_order po ON po.person_id = p.id
  JOIN menu m ON po.menu_id = m.id
  WHERE p.gender = 'female' AND
    m.pizza_name IN ('cheese pizza', 'pepperoni pizza')
) SELECT name FROM data WHERE pizza_name = 'cheese pizza'
INTERSECT
SELECT name FROM data WHERE pizza_name = 'pepperoni pizza';
