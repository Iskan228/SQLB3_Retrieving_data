SELECT dates::DATE AS missing_date FROM
GENERATE_SERIES('2022-01-01'::TIMESTAMP, '2022-01-10'::TIMESTAMP, '1 day') AS dates
LEFT JOIN (
  SELECT id, visit_date FROM person_visits WHERE person_id = 1 OR person_id = 2
) pv ON dates = pv.visit_date
WHERE id IS NULL
ORDER BY 1;
