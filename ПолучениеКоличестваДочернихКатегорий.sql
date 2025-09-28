SELECT 
    parent.name AS "Категория",
    COUNT(child.id) AS "Количество дочерних категорий"
FROM category parent
LEFT JOIN category child ON parent.id = child.parent_id
GROUP BY parent.id, parent.name
ORDER BY "Количество дочерних категорий" DESC;