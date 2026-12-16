SELECT customer_id from(
SELECT customer_id, sum(revenue)
FROM customers
WHERE year = '2020'
GROUP BY customer_id)
WHERE sum > 0