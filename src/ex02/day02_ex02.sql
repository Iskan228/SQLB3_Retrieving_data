SELECT COALESCE(p.name, '-') AS person_name,
COALESCE(pv.visit_date::TEXT, 'null'),
COALESCE(pz.name, '-') AS pizzeria_name
FROM person p
FULL JOIN (
  SELECT person_id, pizzeria_id, visit_date FROM person_visits
  WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03'
) pv ON p.id = pv.person_id
FULL JOIN pizzeria pz ON pv.pizzeria_id = pz.id
ORDER BY 1, 2, 3;
