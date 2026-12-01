/* 1Q Write query to make summary of table payment (calculate Total amount, average amount, minimum amount, maximum amount, variance of amount).
 Result set should give output as shown in figure 1 (schema - sakila). 
 
 Ans I Can't find the output figure 1 in my dashboard so i write with my own */
 
 USE sakila;
 
 SELECT
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount,
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount,
    VARIANCE(amount) AS variance_amount
FROM payment;
 
 /* 2Q Write query to calculate Total amount, average amount, minimum amount of amount from table payment for customer group using window function. 
 (schema - sakila). Output for result set is shown in figure 2.
 
 Ans I Can't find the output figure 2 in my dashboard so i written with my own */
 
 USE sakila;
 
 SELECT customer_id,
       payment_id,
       amount,
       SUM(amount) OVER (PARTITION BY customer_id) AS total_amount,
       AVG(amount) OVER (PARTITION BY customer_id) AS average_amount,
       MIN(amount) OVER (PARTITION BY customer_id) AS minimum_amount
FROM payment;

/* 3Q Write column name/s for below written tables in which null values are allowed (schema – sakila).
 (Hint: Run DESCRIBE command for all the mentioned tables and check Null fields)
 
 Ans I can't find the below written tables in which null values are there so i writen my own query */
 
 USE sakila;
 
DESC payment;
DESC actor;
DESC staff;

-- customer	store_id, active, create_date, last_update 
-- staff	picture
-- actor	No nullable columns
-- category	No nullable columns
-- country	No nullable columns
-- city	No nullable columns

/* 4Q Write query to calculate the incline/decline for number of payments made on each date.
 (schema – sakila, table – payment) Output for result set is shown in figure 3.

Ans I Can't find the output figure 3 in my dashboard so i written with my own */
  

USE sakila;

SELECT payment_date,
       COUNT(payment_id) AS total_payments,
       COUNT(payment_id) -
       LAG(COUNT(payment_id)) OVER (ORDER BY payment_date) AS incline_decline
FROM payment
GROUP BY payment_date
ORDER BY payment_date;




