SELECT seller_name
FROM seller s
WHERE NOT EXISTS(

    SELECT * FROM Orders o
    WHERE sale_date >= '2020-01-01' AND sale_date <= '2020-12-31' 
    AND o.seller_id = s.seller_id
)
ORDER BY seller_name
;

