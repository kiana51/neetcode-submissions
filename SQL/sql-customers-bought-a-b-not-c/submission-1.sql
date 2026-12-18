/*SELECT c.customer_id, c.customer_name from customers c
join orders o on c.customer_id = o.customer_id
group by 1,2
having sum(case when o.product_name = 'A' THEN 1 ELSE 0 END) > 0 AND
    sum(case when o.product_name = 'B' THEN 1 ELSE 0 END) > 0 AND
    sum(case when o.product_name = 'C' THEN 1 ELSE 0 END) = 0 
order by 2*/
/*
SELECT customer_id, customer_name 
FROM
    (SELECT c.customer_id, c.customer_name, 
        sum(case when o.product_name = 'A' THEN 1 ELSE 0 END) as a,
        sum(case when o.product_name = 'B' THEN 1 ELSE 0 END) as b,
        sum(case when o.product_name = 'C' THEN 1 ELSE 0 END) as c
    from customers c
    join orders o on c.customer_id = o.customer_id
    group by 1,2
    order by 2) sub
where a > 0 and b > 0 and c = 0*/

SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.product_name = 'A'

INTERSECT

SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.product_name = 'B'

EXCEPT

SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.product_name = 'C'

ORDER BY customer_name;
  