/* 1Q Write a query to create a view active_customer with all details of customer belonging to store id 1 and with active status = 1.
 (schema – sakila, table - customer ).
 
 Ans */
 
 USE sakila;
 
 CREATE VIEW active_customer AS
SELECT *
FROM customer
-- Using where And keyword
WHERE store_id = 1
  AND active = 1;
  
  SELECT * FROM active_customer;
 
-- Explanation --

-- CREATE VIEW active_customer AS → Creates a new view named active_customer.
-- SELECT * → Includes all columns from the customer table.
-- WHERE store_id = 1 AND active = 1 → Filters only active customers belonging to store 1.
  
  /* 2Q Write query to create view customer_detail that list the customer detail including city name and address also.
  (schema – sakila) (Hint: Result set stored in view customer_detail is shown in below picture)
  
  Ans */
  
  USE sakila;
  
  CREATE VIEW customer_detail AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.store_id,
    c.active,
    a.address,
    ci.city
FROM customer c
-- INNER JOIN
INNER JOIN address a
    ON c.address_id = a.address_id
INNER JOIN city ci
    ON a.city_id = ci.city_id;
    
    SELECT * FROM customer_detail;
    
-- Explanation --

-- customer → Contains customer information.
-- address → Contains customer addresses.
-- city → Contains city names.
-- customer.address_id = address.address_id
-- address.city_id = city.city_id


    
    /* 3Q  Create three users Alpha, Beta and Gama in MySQL Wokbench and assign below mentioned roles\privileges to these users.
    Kindly attach screenshots for each user login, administrative roles, schema privileges.
    
    Ans I can attached the screenshot on assignment -8 u can check in that
    I can't find assign below mentioned roles\privileges to these users
    So i do that with my own choice*/
    
-- Explanation --
    
-- Open MySQL Workbench.

-- Go to Server → Users and Privileges.

-- Click Add Account.

-- Enter Login Name: Alpha.

-- Set password: Anything 

-- Repeat for Beta and Gama.
    