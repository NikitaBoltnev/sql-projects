SELECT po1.name AS person_name1,
       po2.name AS person_name2,
       po1.address AS common_address
FROM person po1
JOIN person po2 ON po2.address = po1.address
WHERE po1.name != po2.name
  AND po1.id > po2.id
ORDER BY person_name1, person_name2, common_address;