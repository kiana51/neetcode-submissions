SELECT c.name FROM customers c
WHERE NOT EXISTS
    (SELECT o.customer_id FROM Orders o WHERE o.customer_id = c.id)

