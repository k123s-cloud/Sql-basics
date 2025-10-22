CREATE TABLE employees (
    emp_id INT PRIMARY KEY NOT NULL,
    emp_name TEXT NOT NULL,
    age INT CHECK (age >= 18),
    email varchar(30) UNIQUE,
    salary DECIMAL(10, 2) DEFAULT 30000
);

#2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide
#examples of common types of constraints.

-- Constraints ensure that database data follows specific standards and business rules, protecting against mistakes like duplicate entries, missing 
-- critical information, or incorrect relationships between tables.
-- They stop incorrect, incomplete, or unrealistic data from being added.

-- Constraints help keep data trustworthy and meaningful for users and applications.

-- They allow centralized management of validation rules, so all data entry systems follow the same rules.

# How Constraints Maintain Data Integrity
-- Enforcing rules at the database level directly prevents entry of bad data before it is stored.

-- Relationships, valid formats, and uniqueness are ensured, reducing errors and maintaining consistency across the database.

-- Business processes and decision-making benefit from reliable data.

# examples

-- Primary Key	Guarantees each record is uniquely identifiable (e.g., emp_id in employees table).	Prevents duplicate and missing records
-- Foreign Key	Links one table to another; e.g., order references customer.	Maintains correct relationships

# 3.Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify
# your answer.

-- You apply a NOT NULL constraint to a column to ensure that every row in the table contains a value for that column, preventing any empty or 
-- missing data. A primary key cannot contain NULL values because its purpose is to uniquely identify each record; a NULL value represents an 
-- unknown or missing identifier, which defeats this purpose and makes a row indistinguishable from others. 

# 4. Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an
# example for both adding and removing a constraint.

# Adding a Constraint:
/* Identify the table and the constraint type: Determine which table needs a new constraint and what type of constraint it will be 
(e.g., PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, NOT NULL).
 Use ALTER TABLE ADD CONSTRAINT: Employ the ALTER TABLE statement followed by ADD CONSTRAINT, specifying a name for the constraint and 
the constraint definition.*/

    /*ALTER TABLE Employees
    ADD CONSTRAINT UQ_EmployeeEmail UNIQUE (Email);*/
    
# Removing a Constraint:
/*Identify the table and constraint name: Determine the table containing the constraint to be removed and the exact name of that constraint.
Use ALTER TABLE DROP CONSTRAINT: Use the ALTER TABLE statement followed by DROP CONSTRAINT and the name of the constraint to be removed.*/

    /*ALTER TABLE Employees
    DROP CONSTRAINT UQ_EmployeeEmail;*/
    
/*5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints.
Provide an example of an error message that might occur when violating a constraint*/

/*Attempting to violate a database constraint, such as a primary key, foreign key, unique, or check constraint, results in the operation 
being rejected by the database and an error message being returned to the user or application. This prevents the database from becoming 
inconsistent and maintaining data integrity. For example, a UNIQUE constraint violation might produce the error: "Attempt to insert 
duplicate key row in object <object_name> with unique index <index_name>".*/ 

#Consequences of Violating Constraints
/*1.Operation Rejection:
The most immediate consequence is that the attempted SQL operation (INSERT, UPDATE, or DELETE) fails and is not executed. 
2.Data Integrity Maintained:
By rejecting the invalid operation, the database prevents data from being entered in an inconsistent or invalid state, thereby maintaining the accuracy and reliability of the data. 
3.Error Message Generation:
The database generates an error message to inform the user or application that the constraint was violated. 
4.Application Logic Trigger:
The error message triggers the application's error handling logic, allowing it to inform the user of the problem and potentially guide them to correct the input. 
Example Error Message (SQL Server)*/

#6. You created a products table without constraints as follows:
CREATE TABLE products (

    product_id INT,

    product_name VARCHAR(50),

    price DECIMAL(10,2));
    describe products;

-- Make product_id a NOT NULL column (required for primary key)
ALTER TABLE products
MODIFY product_id INT NOT NULL;

-- Add PRIMARY KEY constraint on product_id
ALTER TABLE products
ADD PRIMARY KEY (product_id);

-- Set default value for price
ALTER TABLE products
MODIFY price DECIMAL(10,2) DEFAULT 50.00;

use mavenmovies;

#7.You have two tables:
/*SELECT students.student_name, classes.class_name
FROM students
INNER JOIN classes ON students.class_id = classes.class_id;*/

# 8. Consider the following three tables:

/*SELECT orders.order_id, customers.customer_name, products.product_name
FROM products
LEFT JOIN orders ON products.product_id = orders.product_id
LEFT JOIN customers ON orders.customer_id = customers.customer_id;*/

#9. Given the following tables:

/*SELECT p.product_name, SUM(o.quantity * o.price) AS total_sales_amount
FROM products p
INNER JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name;*/

#10. You are given three tables:

/*SELECT o.order_id, c.customer_name, o.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id;*/

# sql commands
# 1-Identify the primary keys and foreign keys in maven movies db. Discuss the differences

/*Primary Keys in Maven Movies DB

Each table has a unique identifier (PK). Examples:

actor → actor_id

actor_award → actor_award_id

address → address_id

advisor → advisor_id

category → category_id

city → city_id

country → country_id

customer → customer_id

film → film_id

film_actor → composite PK (actor_id, film_id)

film_category → composite PK (film_id, category_id)

film_text → film_id

inventory → inventory_id

investor → investor_id

language → language_id

payment → payment_id

rental → rental_id

staff → staff_id

store → store_id*/

/*Foreign Keys in Maven Movies DB

FKs connect tables to enforce referential integrity. Examples:

address.city_id → references city.city_id

city.country_id → references country.country_id

customer.store_id → references store.store_id

customer.address_id → references address.address_id

film.language_id → references language.language_id

film.original_language_id → references language.language_id

film_actor.actor_id → references actor.actor_id

film_actor.film_id → references film.film_id

film_category.film_id → references film.film_id

film_category.category_id → references category.category_id

inventory.film_id → references film.film_id

inventory.store_id → references store.store_id

rental.inventory_id → references inventory.inventory_id

rental.customer_id → references customer.customer_id

rental.staff_id → references staff.staff_id

payment.customer_id → references customer.customer_id

payment.staff_id → references staff.staff_id

payment.rental_id → references rental.rental_id

staff.address_id → references address.address_id

staff.store_id → references store.store_id

store.manager_staff_id → references staff.staff_id

store.address_id → references address.address_id*/

/*Difference Between Primary Keys and Foreign Keys in This DB
Feature	Primary Key (PK)	Foreign Key (FK)
Purpose	Uniquely identifies a record in a table	
Creates a relationship between two tables
Uniqueness	Always unique (no duplicates, no NULLs)
Can have duplicates, can be NULL
Example in DB	film_id in film table uniquely identifies each movie	
film_id in inventory references film(film_id)
Scope	Maintains entity integrity	Maintains referential integrity
Usage in Maven Movies	Tables like actor, film, customer use PKs to ensure each record is distinct	Tables like rental, payment,
 film_actor use FKs to link entities (e.g., customers renting films)*/
 
 # List all details of actors
 
 SELECT * 
FROM actor;

#3 -List all customer information from DB.
SELECT * 
FROM customer;

#4 -List different countries.
SELECT country_id, country
FROM country;

#Display all active customers.

SELECT customer_id, first_name, last_name, email, store_id, address_id, create_date, last_update
FROM customer
WHERE active = 1;

# List of all rental IDs for customer with ID 1.
SELECT rental_id
FROM rental
WHERE customer_id = 1;

# Display all the films whose rental duration is greater than 5 .
select * from film where rental_duration>5;

# 8 - List the total number of films whose replacement cost is greater than $15 and less than $20.
select * from film where replacement_cost>15 and replacement_cost<20;
#  Display the count of unique first names of actors.
select count(distinct first_name) from actor;

#  Display the first 10 records from the customer table .
 select * from customer limit 10;
 
 #  Display the first 3 records from the customer table whose first name starts with ‘b’.
 select * from customer where first_name like "b%" limit 3;
 
 # Display the names of the first 5 movies which are rated as ‘G’.
 select * from film where rating='G' limit 5;
 
 # find all customer whose first name starts with 'a'
 select * from customer where first_name like "a%";
 # find all customer whose first name ends with 'a'
 select * from customer where first_name like "%a";
 
 # Display the list of first 4 cities which start and end with ‘a’ 
 select * from city where city like "a%a" limit 4;
 
 # find all customer whose first name have 'NI' in any position
 select * from customer where  first_name like "%ni%";
 # find all customer whose first name have 'r' in the sedcond position
 select * from customer where first_name like "_r%";
 # find all customer whose first name starts with 'a' and are at least 5 character in length
 select * from customer where first_name like "a____%";
 # find all customer whose first name starts with 'a' and ends with 'o'
 select * from customer where first_name like "a%o";
 # Get the films with pg and pg-13 rating using IN operator.
 SELECT film_id, title, description, rating
FROM film
WHERE rating IN ('PG', 'PG-13');
#  Get the films with length between 50 to 100 using between operator.
SELECT film_id, title, length, rating
FROM film
WHERE length BETWEEN 50 AND 100;
# Get the top 50 actors using limit operator.
SELECT actor_id, first_name, last_name
FROM actor
ORDER BY actor_id
LIMIT 50;
#  Get the distinct film ids from inventory table.
SELECT DISTINCT film_id
FROM inventory;

# functions
#1.Retrieve the total number of rentals made in the Sakila database.
SELECT COUNT(*) AS total_rentals
FROM rental;
#Find the average rental duration (in days) of movies rented from the Sakila database.
SELECT AVG(DATEDIFF(return_date, rental_date)) AS avg_rental_duration_days
FROM rental;
# Display the first name and last name of customers in uppercase.
SELECT UPPER(first_name) AS first_name,
       UPPER(last_name)  AS last_name
FROM customer;
# Extract the month from the rental date and display it alongside the rental ID.
SELECT rental_id,
       MONTH(rental_date) AS rental_month
FROM rental;
# Retrieve the count of rentals for each customer (display customer ID and the count of rentals).
SELECT customer_id,
       COUNT(rental_id) AS rental_count
FROM rental
GROUP BY customer_id
ORDER BY rental_count DESC;
# Find the total revenue generated by each store.
SELECT s.store_id,
       SUM(p.amount) AS total_revenue
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN store s ON i.store_id = s.store_id
GROUP BY s.store_id;
# Determine the total number of rentals for each category of movies.
#Find the average rental rate of movies in each language.
SELECT l.name AS language,
       AVG(f.rental_rate) AS avg_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name
ORDER BY avg_rental_rate DESC;

# joins

#1.Display the title of the movie, customer s first name, and last name who rented it
SELECT f.title AS movie_title,
       c.first_name,
       c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id
ORDER BY f.title, c.last_name;
 # Retrieve the names of all actors who have appeared in the film "Gone with the Wind."
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Gone with the Wind';

# Retrieve the customer names along with the total amount they've spent on rentals.
SELECT 
    c.first_name, 
    c.last_name, 
    SUM(p.amount) AS total_amount_spent
FROM customer c
JOIN payment p 
    ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_amount_spent DESC;

# List the titles of movies rented by each customer in a particular city (e.g., 'London').

SELECT 
    c.first_name, 
    c.last_name, 
    f.title AS movie_title
FROM customer c
JOIN address a 
    ON c.address_id = a.address_id
JOIN city ci 
    ON a.city_id = ci.city_id
JOIN rental r 
    ON c.customer_id = r.customer_id
JOIN inventory i 
    ON r.inventory_id = i.inventory_id
JOIN film f 
    ON i.film_id = f.film_id
WHERE ci.city = 'London'
ORDER BY c.first_name, c.last_name, f.title;


# Advanced joins and group by:

# Display the top 5 rented movies along with the number of times they've been rented.

SELECT 
    f.title AS movie_title, 
    COUNT(r.rental_id) AS times_rented
FROM film f
JOIN inventory i 
    ON f.film_id = i.film_id
JOIN rental r 
    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY times_rented DESC
LIMIT 5;

# Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).

SELECT 
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN store s ON i.store_id = s.store_id
WHERE s.store_id IN (1, 2)
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT s.store_id) = 2;


# Windows function:

#  Rank the customers based on the total amount they've spent on rentals.

SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_amount_spent,
    RANK() OVER (ORDER BY SUM(p.amount) DESC) AS rank_position
FROM customer c
JOIN payment p 
    ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_amount_spent DESC;

# Calculate the cumulative revenue generated by each film over time.

SELECT 
    f.film_id,
    f.title AS film_title,
    p.payment_date,
    SUM(p.amount) AS daily_revenue,
    SUM(SUM(p.amount)) OVER (
        PARTITION BY f.film_id 
        ORDER BY p.payment_date
    ) AS cumulative_revenue
FROM film f
JOIN inventory i 
    ON f.film_id = i.film_id
JOIN rental r 
    ON i.inventory_id = r.inventory_id
JOIN payment p 
    ON r.rental_id = p.rental_id
GROUP BY f.film_id, f.title, p.payment_date
ORDER BY f.title, p.payment_date;

#  Determine the average rental duration for each film, considering films with similar lengths.

SELECT 
    f.film_id,
    f.title AS film_title,
    f.length AS film_length,
    AVG(DATEDIFF(r.return_date, r.rental_date)) AS avg_rental_duration,
    AVG(AVG(DATEDIFF(r.return_date, r.rental_date))) 
        OVER (PARTITION BY f.length) AS avg_duration_for_similar_length
FROM film f
JOIN inventory i 
    ON f.film_id = i.film_id
JOIN rental r 
    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title, f.length
ORDER BY f.length, f.title;

#  Identify the top 3 films in each category based on their rental counts.

SELECT *
FROM (
    SELECT 
        c.name AS category_name,
        f.title AS film_title,
        COUNT(r.rental_id) AS rental_count,
        ROW_NUMBER() OVER (
            PARTITION BY c.category_id 
            ORDER BY COUNT(r.rental_id) DESC
        ) AS rank_in_category
    FROM film f
    JOIN film_category fc 
        ON f.film_id = fc.film_id
    JOIN category c 
        ON fc.category_id = c.category_id
    JOIN inventory i 
        ON f.film_id = i.film_id
    JOIN rental r 
        ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, c.name, f.film_id, f.title
) ranked_films
WHERE rank_in_category <= 3
ORDER BY category_name, rank_in_category;

#  Calculate the difference in rental counts between each customer's total rentals and the average rentals across all customers.

SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS total_rentals,
    AVG(COUNT(r.rental_id)) OVER () AS avg_rentals_all_customers,
    COUNT(r.rental_id) - AVG(COUNT(r.rental_id)) OVER () AS rental_diff
FROM customer c
LEFT JOIN rental r 
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY rental_diff DESC;

# Find the monthly revenue trend for the entire rental store over time.

SELECT 
    DATE_FORMAT(p.payment_date, '%Y-%m') AS month,
    SUM(p.amount) AS monthly_revenue,
    SUM(SUM(p.amount)) OVER (ORDER BY DATE_FORMAT(p.payment_date, '%Y-%m')) AS cumulative_revenue
FROM payment p
GROUP BY DATE_FORMAT(p.payment_date, '%Y-%m')
ORDER BY month;

# Identify the customers whose total spending on rentals falls within the top 20% of all customers.

SELECT 
    customer_id,
    first_name,
    last_name,
    total_spent
FROM (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(p.amount) AS total_spent,
        NTILE(5) OVER (ORDER BY SUM(p.amount) DESC) AS spending_percentile
    FROM customer c
    JOIN payment p 
        ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
) ranked_customers
WHERE spending_percentile = 1
ORDER BY total_spent DESC;

#  Calculate the running total of rentals per category, ordered by rental count.

SELECT
    c.name AS category_name,
    COUNT(r.rental_id) AS rental_count,
    SUM(COUNT(r.rental_id)) OVER (ORDER BY COUNT(r.rental_id)) AS running_total
FROM
    rental r
JOIN
    inventory i ON r.inventory_id = i.inventory_id
JOIN
    film f ON i.film_id = f.film_id
JOIN
    film_category fc ON f.film_id = fc.film_id
JOIN
    category c ON fc.category_id = c.category_id
GROUP BY
    c.name
ORDER BY
    rental_count;
    
# . Find the films that have been rented less than the average rental count for their respective categories.

WITH film_rentals AS (
    SELECT
        f.film_id,
        f.title,
        c.category_id,
        c.name AS category_name,
        COUNT(r.rental_id) AS rental_count
    FROM
        film f
    JOIN
        film_category fc ON f.film_id = fc.film_id
    JOIN
        category c ON fc.category_id = c.category_id
    LEFT JOIN
        inventory i ON f.film_id = i.film_id
    LEFT JOIN
        rental r ON i.inventory_id = r.inventory_id
    GROUP BY
        f.film_id, f.title, c.category_id, c.name
),
category_avg AS (
    SELECT
        category_id,
        AVG(rental_count) AS avg_rentals
    FROM
        film_rentals
    GROUP BY
        category_id
)
SELECT
    fr.film_id,
    fr.title,
    fr.category_name,
    fr.rental_count,
    ca.avg_rentals
FROM
    film_rentals fr
JOIN
    category_avg ca ON fr.category_id = ca.category_id
WHERE
    fr.rental_count < ca.avg_rentals
ORDER BY
    fr.category_name, fr.rental_count;
    
    #  Identify the top 5 months with the highest revenue and display the revenue generated in each month.
    
    SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS month,
    SUM(amount) AS total_revenue
FROM
    payment
GROUP BY
    DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY
    total_revenue DESC
LIMIT 5;


# Normalisation & CTE:

# 1. First Normal Form (1NF):
# a. Identify a table in the Sakila database that violates 1NF. Explain how you would normalize it to achieve 1NF.

/*A table is in First Normal Form (1NF) if:

Each column contains atomic values (no sets, arrays, or multiple values in a single column).

Each row is unique (usually via a primary key).

Violations typically happen when a column stores multiple values in one field.

Example in Sakila:-

Consider the customer table. Suppose someone tried to store multiple phone numbers in one column like this:

| customer_id | first_name | last_name | phones       |
| ----------- | ---------- | --------- | ------------ |
| 1           | John       | Doe       | 12345, 67890 |
| 2           | Jane       | Smith     | 98765        |

We can split the multi-valued attribute into a separate table. For example:

Customer Table (1NF-compliant)
| customer_id | first_name | last_name |
| ----------- | ---------- | --------- |
| 1           | John       | Doe       |
| 2           | Jane       | Smith     |

| customer_id | phone_number |
| ----------- | ------------ |
| 1           | 12345        |
| 1           | 67890        |
| 2           | 98765        |*/

# Second Normal Form (2NF):
# a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. If it violates 2NF, explain the steps to normalize it.

/* A table is in Second Normal Form (2NF) if:

It is already in 1NF.

Every non-key column is fully functionally dependent on the entire primary key, not just part of a composite key.

Violation of 2NF happens when a table has a composite primary key and some columns depend only on part of that key (partial dependency).

Example in Sakila:-
Consider the film_actor table:
| actor_id | film_id | first_name | last_name |
| -------- | ------- | ---------- | --------- |
| 1        | 1       | PENELOPE   | GUINESS   |
| 2        | 1       | NICK       | WAHLBERG  |
The primary key here is (actor_id, film_id) because a combination uniquely identifies a record.

Columns first_name and last_name depend only on actor_id, not on the combination (actor_id, film_id).

This is a partial dependency → violates 2NF.

We split the table so that non-key attributes depend fully on the primary key:

Step 1: Keep the association table.
| actor_id | film_id |
| -------- | ------- |
| 1        | 1       |
| 2        | 1       |

Step 2: Move dependent attributes to another table
| actor_id | first_name | last_name |
| -------- | ---------- | --------- |
| 1        | PENELOPE   | GUINESS   |
| 2        | NICK       | WAHLBERG  |*/

# Third Normal Form (3NF):
# a. Identify a table in Sakila that violates 3NF. Describe the transitive dependencies present and  outline the steps to normalize the table to 3NF.

/*A table is in Third Normal Form (3NF) if:

It is already in 2NF.

There are no transitive dependencies — i.e., non-key columns depend only on the primary key and not on other non-key columns.

Violation occurs when a non-key column depends on another non-key column.

Example in Sakila:-
Consider the payment table:
| payment_id | customer_id | staff_id | rental_id | amount | payment_date | customer_name |
| ---------- | ----------- | -------- | --------- | ------ | ------------ | ------------- |
| 1          | 1           | 2        | 10        | 5.99   | 2023-01-01   | John Doe      |

Step 1: Remove the transitive dependency

Keep payment table with only attributes that depend directly on payment_id:
Payment Table:
payment_id | customer_id | staff_id | rental_id | amount | payment_date
Step 2: Store dependent attributes in their respective tables

customer_name should be in the customer table:
Customer Table:
customer_id | first_name | last_name
Step 3: Link via foreign key

payment.customer_id → customer.customer_id*/

#  Normalization Process:
# a. Take a specific table in Sakila and guide through the process of normalizing it from the initial unnormalized  form up to at least 2NF.

/* 1. Initial Unnormalized Form (UNF)

Suppose we have a table like this:
| rental_id | customer_name | customer_phone | film_title | actor_names                     | rental_date | amount |
| --------- | ------------- | -------------- | ---------- | ------------------------------- | ----------- | ------ |
| 1         | John Doe      | 12345,67890    | Matrix     | Keanu Reeves, Carrie-Anne Moss  | 2023-01-01  | 5.99   |
| 2         | Jane Smith    | 98765          | Titanic    | Leonardo DiCaprio, Kate Winslet | 2023-01-02  | 6.99   |

Problems / Violations:

Multi-valued attributes: customer_phone, actor_names

Repeating groups: Multiple actors per film stored in one row

Redundancy: Customer info repeats if they rent multiple films

2. Convert to First Normal Form (1NF)

Goal: Make all attributes atomic and remove repeating groups.

Step: Split multi-valued attributes into separate rows:

Rental Table (1NF):
| rental_id | customer_name | customer_phone | film_title | actor_name        | rental_date | amount |
| --------- | ------------- | -------------- | ---------- | ----------------- | ----------- | ------ |
| 1         | John Doe      | 12345          | Matrix     | Keanu Reeves      | 2023-01-01  | 5.99   |
| 1         | John Doe      | 12345          | Matrix     | Carrie-Anne Moss  | 2023-01-01  | 5.99   |
| 1         | John Doe      | 67890          | Matrix     | Keanu Reeves      | 2023-01-01  | 5.99   |
| 1         | John Doe      | 67890          | Matrix     | Carrie-Anne Moss  | 2023-01-01  | 5.99   |
| 2         | Jane Smith    | 98765          | Titanic    | Leonardo DiCaprio | 2023-01-02  | 6.99   |
| 2         | Jane Smith    | 98765          | Titanic    | Kate Winslet      | 2023-01-02  | 6.99   |

3. Convert to Second Normal Form (2NF)

Goal: Eliminate partial dependencies. Every non-key column should depend on the whole primary key.

Step 1: Identify composite key.

In this 1NF table, the primary key could be (rental_id, actor_name, customer_phone) to uniquely identify each row.

But customer_name depends only on customer_phone, not the full key.

film_title depends on film not rental + actor + phone.

Step 2: Split into multiple tables to remove partial dependencies.

Customer Table:
| customer_id | customer_name |
| ----------- | ------------- |
| 1           | John Doe      |
| 2           | Jane Smith    |

Customer_Phone Table:
| customer_id | phone_number |
| ----------- | ------------ |
| 1           | 12345        |
| 1           | 67890        |
| 2           | 98765        |

| film_id | film_title |
| ------- | ---------- |
| 1       | Matrix     |
| 2       | Titanic    |

| film_id | actor_name        |
| ------- | ----------------- |
| 1       | Keanu Reeves      |
| 1       | Carrie-Anne Moss  |
| 2       | Leonardo DiCaprio |
| 2       | Kate Winslet      |

| rental_id | customer_id | film_id | rental_date | amount |
| --------- | ----------- | ------- | ----------- | ------ |
| 1         | 1           | 1       | 2023-01-01  | 5.99   |
| 2         | 2           | 2       | 2023-01-02  | 6.99   |*/

#   CTE Basics:
# a. Write a query using a CTE to retrieve the distinct list of actor names and the number of films they have acted in from the actor and film_actor tables.

WITH actor_film_count AS (
    SELECT
        a.actor_id,
        CONCAT(a.first_name, ' ', a.last_name) AS actor_name,
        COUNT(fa.film_id) AS film_count
    FROM
        actor a
    JOIN
        film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY
        a.actor_id, a.first_name, a.last_name
)
SELECT
    actor_name,
    film_count
FROM
    actor_film_count
ORDER BY
    film_count DESC, actor_name;
    
#  CTE with Joins:
# a. Create a CTE that combines information from the film and language tables to display the film title, language name and rental rate.

WITH film_language_info AS (
    SELECT
        f.film_id,
        f.title AS film_title,
        l.name AS language_name,
        f.rental_rate
    FROM
        film f
    JOIN
        language l ON f.language_id = l.language_id
)
SELECT
    film_title,
    language_name,
    rental_rate
FROM
    film_language_info
ORDER BY
    film_title;
    
# CTE for Aggregation:
# a. Write a query using a CTE to find the total revenue generated by each customer (sum of payments) from the customer  and payment tables.

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        SUM(p.amount) AS total_revenue
    FROM
        customer c
    JOIN
        payment p ON c.customer_id = p.customer_id
    GROUP BY
        c.customer_id, c.first_name, c.last_name
)
SELECT
    customer_name,
    total_revenue
FROM
    customer_revenue
ORDER BY
    total_revenue DESC;
    
# CTE with Window Functions:
# a. Utilize a CTE with a window function to rank films based on their rental duration from the film table.

WITH film_ranking AS (
    SELECT
        film_id,
        title AS film_title,
        rental_duration,
        RANK() OVER (ORDER BY rental_duration DESC) AS rental_rank
    FROM
        film
)
SELECT
    film_title,
    rental_duration,
    rental_rank
FROM
    film_ranking
ORDER BY
    rental_rank, film_title;
    
# CTE and Filtering:
# a. Create a CTE to list customers who have made more than two rentals, and then join this CTE with the customer table to retrieve additional customer details.

WITH frequent_renters AS (
    SELECT
        customer_id,
        COUNT(rental_id) AS rental_count
    FROM
        rental
    GROUP BY
        customer_id
    HAVING
        COUNT(rental_id) > 2
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    fr.rental_count
FROM
    frequent_renters fr
JOIN
    customer c ON fr.customer_id = c.customer_id
ORDER BY
    fr.rental_count DESC, c.last_name;
    
# CTE for Date Calculations:
# a. Write a query using a CTE to find the total number of rentals made each month, considering the rental_date from the rental table.

WITH monthly_rentals AS (
    SELECT
        DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
        COUNT(rental_id) AS total_rentals
    FROM
        rental
    GROUP BY
        DATE_FORMAT(rental_date, '%Y-%m')
)
SELECT
    rental_month,
    total_rentals
FROM
    monthly_rentals
ORDER BY
    rental_month;
    
# CTE and Self-Join:
# a. Create a CTE to generate a report showing pairs of actors who have appeared in the same film together,  using the film_actor table.

WITH actor_pairs AS (
    SELECT
        fa1.film_id,
        fa1.actor_id AS actor1_id,
        fa2.actor_id AS actor2_id
    FROM
        film_actor fa1
    JOIN
        film_actor fa2 
        ON fa1.film_id = fa2.film_id
        AND fa1.actor_id < fa2.actor_id  -- ensures unique pairs, no duplicates
)
SELECT
    ap.film_id,
    a1.first_name || ' ' || a1.last_name AS actor1_name,
    a2.first_name || ' ' || a2.last_name AS actor2_name
FROM
    actor_pairs ap
JOIN
    actor a1 ON ap.actor1_id = a1.actor_id
JOIN
    actor a2 ON ap.actor2_id = a2.actor_id
ORDER BY
    ap.film_id, actor1_name, actor2_name;
    
# CTE for Recursive Search:
# a. Implement a recursive CTE to find all employees in the staff table who report to a specific manager, considering the reports_to column

WITH RECURSIVE reporting_hierarchy AS (
    SELECT
        staff_id,
        first_name,
        last_name,
        reports_to
    FROM
        staff
    WHERE
        staff_id = 1  

    UNION ALL
    SELECT
        s.staff_id,
        s.first_name,
        s.last_name,
        s.reports_to
    FROM
        staff s
    JOIN
        reporting_hierarchy rh ON s.reports_to = rh.staff_id
)
SELECT
    staff_id,
    first_name,
    last_name,
    reports_to
FROM
    reporting_hierarchy
WHERE
    staff_id != 1  
ORDER BY
    staff_id;




 
