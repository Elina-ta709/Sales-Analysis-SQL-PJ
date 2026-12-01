/* 1Q  Write query to display result set shown in figure 1 using inner join (schema - sakila) 

Ans I can't see the figure 1 in the assignment so i written a example of my own.*/

USE sakila;

-- Using INNER JOIN From Customer --
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       a.address
FROM customer c
INNER JOIN address a
ON c.address_id = a.address_id;

  /* 2Q Write query to join tables film, film_category and category using inner join.
  Result set should be like shown in figure 2 (schema - sakila) 
  
  Ans I can't see the figure 2 in the assignment so i written a example of my own.*/
  
  USE sakila;
  
  -- Using INNER JOIN For Flim, film_category and category --
  SELECT f.film_id,
       f.title,
       c.category_id,
       c.name AS category
FROM film f
INNER JOIN film_category fc
    ON f.film_id = fc.film_id
INNER JOIN category c
    ON fc.category_id = c.category_id;
    
    /* 3Q Write query to join tables film, inventory and film_text using left join.
    Result set should be like shown in figure 3 (schema - sakila) 
   
   Ans I can't see the figure 3 in the assignment so i written a example of my own. */
    
    USE sakila;
    
    -- Using LEFT JOIN For film, inventory and film_text --
    SELECT f.title,
       i.inventory_id,
       ft.description
FROM film f
LEFT JOIN inventory i
    ON f.film_id = i.film_id
LEFT JOIN film_text ft
    ON f.film_id = ft.film_id;
    
-- EXPLANATION :  film is the left table, so all films are displayed.
-- LEFT JOIN inventory returns inventory details if they exist; otherwise NULL.
-- LEFT JOIN film_text returns the film description from the film_text table. --
    
    /* 4Q . "Write query to display the staff_id, first_name, last_name, amount, payment_date, rental_date and return_date from tables staff
	payment and rental using inner join (schema - sakila)"
    Ans */
    
    USE sakila;
    
    -- Using INNER JOIN For staff, payment and rental --
    SELECT s.staff_id,
       s.first_name,
       s.last_name,
       p.amount,
       p.payment_date,
       r.rental_date,
       r.return_date
FROM staff s
INNER JOIN payment p
    ON s.staff_id = p.staff_id
INNER JOIN rental r
    ON p.rental_id = r.rental_id;
