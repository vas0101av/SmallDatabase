SELECT 
    c.name AS "Имя клиента",
    SUM(n.price * oi.quantity) AS "Сумма заказов"
FROM customer c
JOIN "order" o ON c.id = o.fk_customer
JOIN order_item oi ON o.id = oi.fk_order_id
JOIN nomenclature n ON oi.fk_nomenclature_id = n.id
GROUP BY c.id, c.name
ORDER BY "Сумма заказов" DESC;