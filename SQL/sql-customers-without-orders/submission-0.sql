SELECT c.name FROM Customers c
    LEFT JOIN Orders o on c.id = o.customer_id
    WHERE o.id IS null -- use is null to check for missing
-- customers with null in order table never placed an order
;
