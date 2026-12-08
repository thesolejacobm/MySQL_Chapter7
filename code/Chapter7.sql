/* Query 1
  Find out how many payments are greater than average
    Steps:
        figure out the average of the payments = DONE
        figure out how many of those payments are greater than average
*/

USE if26jacof_sakila;
SELECT COUNT(amount) AS payment_above_avg
FROM payment
where amount > (SELECT AVG(amount) FROM payment);

/*
Query 2.a
    NEEDS:
        - WHERE and IN clauses
        - Display all payments for customers with store_id 2
        - Order by customer_id and payment_date
*/

USE if26jacof_sakila;
SELECT customer_id, payment_date, amount FROM payment
WHERE customer_id IN
    (
        SELECT customer_id
        FROM customer
        WHERE store_id = 2
    )
ORDER BY customer_id, payment_date DESC;

/*
Query 2.b
    NEEDS:
        - Inner Join between customer and payment
        - Display all payments for customers with store_id 2
        - Order by customer_id and payment_date
*/

SELECT payment.customer_id, payment.payment_date, payment.amount FROM payment
INNER JOIN customer on payment.customer_id = customer.customer_id
WHERE customer.store_id = 2;

/*
 Query 3.a
    NEEDS:
        - Subquery in the WHERE clause using ALL operator
        - Display customer payments where amount is greater than customer 1's
        - order by customer id and payment date
 */

USE if26jacof_sakila;
SELECT customer_id, payment_date, amount FROM payment
WHERE amount > ALL (
    SELECT amount
    FROM payment
    WHERE customer_id = 1
)
ORDER BY customer_id, payment_date

/*
 Query 3.b
    NEEDS:
        - Subquery using the MAX function instead of the ALL Operator
        - Rewrite 3.a
 */

USE if26jacof_sakila;
SELECT customer_id, payment_date, amount FROM payment
WHERE amount > (SELECT MAX(amount) FROM payment WHERE customer_id=1)
ORDER BY customer_id, payment_date

/*
 Query 4.a
    NEEDS:
        - Use the AVG function to display each customer's amount paid
 */

USE if26jacof_sakila;
SELECT customer_id, AVG(amount)
FROM payment
GROUP BY customer_id;

/*
 Query 4.b
    NEEDS:
        - Use a correlated subquery in the WHERE clause
        - Count all customer's payments that are higher than the average
 */

USE if26jacof_sakila;
SELECT customer_id, count(amount) as amount_above_avg
FROM payment payment1
WHERE amount > (
        SELECT avg(amount)
        FROM payment payment2
        WHERE payment2.customer_id = payment1.customer_id
    )
GROUP by customer_id;
