SELECT m.pizza_name, pz.name
FROM person_order po
JOIN person p ON po.person_id = p.id
JOIN menu m ON po.menu_id = m.id
JOIN pizzeria pz ON m.pizzeria_id = pz.id
WHERE p.name IN ('Anna', 'Denis')
ORDER BY 1, 2;
