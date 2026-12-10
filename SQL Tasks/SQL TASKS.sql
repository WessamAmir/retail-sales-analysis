use sakila
show tables


Part 1:

SELECT * FROM customer;

SELECT first_name, last_name FROM customer;

SELECT title, description FROM film;

SELECT * FROM customer WHERE active = 1;

SELECT * FROM customer WHERE active = 0;

SELECT * FROM customer WHERE store_id = 1;

SELECT * FROM customer WHERE store_id = 2;

SELECT * FROM film WHERE rating = 'PG';

SELECT * FROM film WHERE rating = 'R';

SELECT * FROM film WHERE rating = 'G';

SELECT * FROM film WHERE rental_rate = 0.99;

SELECT * FROM film WHERE rental_rate = 4.99;

SELECT * FROM film WHERE length > 150;

SELECT * FROM film WHERE length < 60;

SELECT * FROM film WHERE replacement_cost > 25;

SELECT * FROM film WHERE replacement_cost < 15;

SELECT * FROM payment WHERE amount = 5.99;

SELECT * FROM payment WHERE amount > 7;

SELECT * FROM customer WHERE first_name = 'JOHN';

SELECT * FROM customer WHERE last_name = 'SMITH';

SELECT * FROM staff WHERE store_id = 1;

SELECT * FROM staff WHERE store_id = 2;

SELECT * FROM rental WHERE rental_date > '2005-06-01';

SELECT * FROM payment WHERE payment_date > '2005-07-01';

SELECT * FROM film WHERE rental_duration = 5;

SELECT * FROM film WHERE rental_duration > 5;

SELECT * FROM customer WHERE address_id > 100;

SELECT * FROM film WHERE language_id = 1;

SELECT * FROM payment WHERE customer_id = 10;

SELECT * FROM rental WHERE customer_id = 20;



Part 2:

SELECT * FROM customer WHERE active = 1 AND store_id = 1;

SELECT * FROM customer WHERE active = 1 AND store_id = 2;

SELECT * FROM film WHERE rating = 'PG' AND rental_rate < 3;

SELECT * FROM film WHERE rating = 'R' AND length > 120;

SELECT * FROM film WHERE rental_rate > 2 AND replacement_cost > 20;

SELECT * FROM customer WHERE store_id = 1 OR store_id = 2;

SELECT * FROM film WHERE rating = 'G' OR rating = 'PG';

SELECT * FROM film WHERE rating = 'PG-13' OR rating = 'R';

SELECT * FROM payment WHERE amount BETWEEN 2 AND 6;

SELECT * FROM film WHERE length BETWEEN 80 AND 120;

SELECT * FROM film WHERE replacement_cost BETWEEN 15 AND 25;

SELECT * FROM customer WHERE customer_id BETWEEN 10 AND 30;

SELECT * FROM rental WHERE rental_id BETWEEN 100 AND 200;

SELECT * FROM payment WHERE amount <> 5.99;

SELECT * FROM film WHERE rating <> 'R';

SELECT * FROM customer WHERE active = 0;

SELECT * FROM film WHERE rental_rate <> 0.99;

SELECT * FROM payment WHERE amount > 3 AND amount < 8;

SELECT * FROM film WHERE rating = 'PG' AND length BETWEEN 90 AND 150;

SELECT * FROM customer WHERE active = 1 AND (store_id = 2 OR store_id = 1);



Part 3:

SELECT DISTINCT rating FROM film;

SELECT DISTINCT rental_rate FROM film;

SELECT DISTINCT rental_duration FROM film;

SELECT DISTINCT length FROM film;

SELECT DISTINCT replacement_cost FROM film;

SELECT DISTINCT store_id FROM customer;

SELECT DISTINCT language_id FROM film;

SELECT DISTINCT amount FROM payment;

SELECT DISTINCT staff_id FROM payment;

SELECT DISTINCT customer_id FROM rental;

SELECT DISTINCT film_id FROM inventory;

SELECT DISTINCT rental_date FROM rental;

SELECT DISTINCT payment_date FROM payment;

SELECT DISTINCT rating, rental_rate FROM film;

SELECT DISTINCT rental_duration, replacement_cost FROM film;



Part 3:

SELECT * FROM customer LIMIT 5;

SELECT * FROM film LIMIT 10;

SELECT * FROM payment LIMIT 15;

SELECT * FROM rental LIMIT 20;

SELECT * FROM staff LIMIT 3;

SELECT title, rating FROM film LIMIT 8;

SELECT first_name, last_name, email FROM customer LIMIT 10;

SELECT payment_id, amount FROM payment LIMIT 5;

SELECT title, rental_rate FROM film LIMIT 7;

SELECT * FROM inventory LIMIT 12;

SELECT * FROM customer LIMIT 10 OFFSET 9;

SELECT * FROM film LIMIT 5 OFFSET 19;

SELECT * FROM payment LIMIT 10 OFFSET 14;

SELECT * FROM film ORDER BY length DESC LIMIT 3;

SELECT * FROM customer ORDER BY first_name ASC LIMIT 5;



Part 5:

SELECT * FROM customer ORDER BY first_name ASC;

SELECT * FROM customer ORDER BY last_name DESC;

SELECT * FROM film ORDER BY rental_rate ASC;

SELECT * FROM film ORDER BY rental_rate DESC;

SELECT * FROM film ORDER BY length ASC;

SELECT * FROM film ORDER BY length DESC;

SELECT * FROM film ORDER BY replacement_cost DESC;

SELECT * FROM payment ORDER BY amount ASC;

SELECT * FROM payment ORDER BY amount DESC;

SELECT * FROM rental ORDER BY rental_date DESC;

SELECT * FROM customer ORDER BY customer_id DESC;

SELECT * FROM film ORDER BY title ASC;

SELECT * FROM film ORDER BY rating ASC;

SELECT * FROM payment ORDER BY payment_date DESC;

SELECT * FROM staff ORDER BY first_name ASC;

SELECT * FROM film ORDER BY rental_duration DESC;

SELECT * FROM customer ORDER BY store_id ASC, first_name ASC;

SELECT * FROM film ORDER BY rating ASC, rental_rate ASC;

SELECT * FROM payment ORDER BY customer_id ASC, amount DESC;

SELECT * FROM film ORDER BY length ASC, rental_rate DESC;



Part 6:

SELECT COUNT(*) FROM customer;

SELECT COUNT(*) FROM film;

SELECT COUNT(*) FROM payment;

SELECT COUNT(*) FROM rental;

SELECT COUNT(*) FROM staff;

SELECT SUM(amount) FROM payment;

SELECT AVG(amount) FROM payment;

SELECT MAX(amount) FROM payment;

SELECT MIN(amount) FROM payment;

SELECT AVG(length) FROM film;

SELECT MAX(length) FROM film;

SELECT MIN(length) FROM film;

SELECT MAX(replacement_cost) FROM film;

SELECT MIN(replacement_cost) FROM film;

SELECT AVG(rental_rate) FROM film;

SELECT SUM(replacement_cost) FROM film;

SELECT MAX(rental_duration) FROM film;

SELECT MIN(rental_duration) FROM film;

SELECT COUNT(*) FROM customer WHERE active = 1;

SELECT COUNT(*) FROM customer WHERE active = 0;

SELECT AVG(replacement_cost) FROM film;

SELECT MAX(rental_rate) FROM film;

SELECT MIN(rental_rate) FROM film;

SELECT COUNT(*) FROM inventory;

SELECT COUNT(DISTINCT customer_id) FROM payment;



Part 7:

SELECT store_id, COUNT(*) FROM customer GROUP BY store_id;

SELECT rating, COUNT(*) FROM film GROUP BY rating;

SELECT rating, AVG(rental_rate) FROM film GROUP BY rating;

SELECT rating, MAX(length) FROM film GROUP BY rating;

SELECT rating, MIN(length) FROM film GROUP BY rating;

SELECT rating, AVG(length) FROM film GROUP BY rating;

SELECT rental_duration, COUNT(*) FROM film GROUP BY rental_duration;

SELECT rental_rate, COUNT(*) FROM film GROUP BY rental_rate;

SELECT customer_id, SUM(amount) FROM payment GROUP BY customer_id;

SELECT customer_id, AVG(amount) FROM payment GROUP BY customer_id;

SELECT customer_id, COUNT(*) FROM payment GROUP BY customer_id;

SELECT customer_id, MAX(amount) FROM payment GROUP BY customer_id;

SELECT customer_id, MIN(amount) FROM payment GROUP BY customer_id;

SELECT customer_id, COUNT(*) FROM rental GROUP BY customer_id;

SELECT staff_id, COUNT(*) FROM payment GROUP BY staff_id;

SELECT staff_id, SUM(amount) FROM payment GROUP BY staff_id;

SELECT staff_id, AVG(amount) FROM payment GROUP BY staff_id;

SELECT replacement_cost, COUNT(*) FROM film GROUP BY replacement_cost;

SELECT film_id, COUNT(*) FROM inventory GROUP BY film_id;

SELECT inventory_id, COUNT(*) FROM rental GROUP BY inventory_id;

SELECT staff_id, SUM(amount) FROM payment GROUP BY staff_id;

SELECT active, COUNT(*) FROM customer GROUP BY active;

SELECT language_id, COUNT(*) FROM film GROUP BY language_id;

SELECT DATE(payment_date), SUM(amount) FROM payment GROUP BY DATE(payment_date);

SELECT DATE(payment_date), COUNT(*) FROM payment GROUP BY DATE(payment_date);



Part 8:

SELECT rating, COUNT(*) FROM film GROUP BY rating HAVING COUNT(*) > 100;

SELECT rating, COUNT(*) FROM film GROUP BY rating HAVING COUNT(*) < 100;

SELECT customer_id, COUNT(*) FROM payment GROUP BY customer_id HAVING COUNT(*) > 20;

SELECT customer_id, COUNT(*) FROM payment GROUP BY customer_id HAVING COUNT(*) < 10;

SELECT customer_id, SUM(amount) FROM payment GROUP BY customer_id HAVING SUM(amount) > 100;

SELECT customer_id, AVG(amount) FROM payment GROUP BY customer_id HAVING AVG(amount) > 5;

SELECT customer_id, MAX(amount) FROM payment GROUP BY customer_id HAVING MAX(amount) > 8;

SELECT rental_duration, COUNT(*) FROM film GROUP BY rental_duration HAVING COUNT(*) > 50;

SELECT rental_rate, COUNT(*) FROM film GROUP BY rental_rate HAVING COUNT(*) > 100;

SELECT rating, AVG(length) FROM film GROUP BY rating HAVING AVG(length) > 100;

SELECT staff_id, COUNT(*) FROM payment GROUP BY staff_id HAVING COUNT(*) > 500;

SELECT staff_id, SUM(amount) FROM payment GROUP BY staff_id HAVING SUM(amount) > 3000;

SELECT customer_id, COUNT(*) FROM rental GROUP BY customer_id HAVING COUNT(*) > 15;

SELECT customer_id, SUM(amount) FROM payment GROUP BY customer_id HAVING SUM(amount) < 50;

SELECT rating, MAX(replacement_cost) FROM film GROUP BY rating HAVING MAX(replacement_cost) > 25;

SELECT length, COUNT(*) FROM film GROUP BY length HAVING COUNT(*) > 10;

SELECT amount, COUNT(*) FROM payment GROUP BY amount HAVING COUNT(*) > 100;

SELECT customer_id, MIN(amount) FROM payment GROUP BY customer_id HAVING MIN(amount) > 2;

SELECT staff_id, AVG(amount) FROM payment GROUP BY staff_id HAVING AVG(amount) > 4;

SELECT rating, AVG(rental_rate) FROM film GROUP BY rating HAVING AVG(rental_rate) > 2;



Part 9:

SELECT c.first_name, c.last_name, p.amount 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id;

SELECT c.first_name, c.last_name, p.payment_date 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id;

SELECT DISTINCT c.customer_id, c.first_name, c.last_name 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
WHERE p.amount > 5;

SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
GROUP BY c.customer_id, c.first_name, c.last_name;

SELECT c.customer_id, COUNT(p.payment_id) 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
GROUP BY c.customer_id;

SELECT c.customer_id, SUM(p.amount) 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
GROUP BY c.customer_id 
HAVING SUM(p.amount) > 100;

SELECT c.first_name, c.last_name, p.amount 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
ORDER BY p.amount DESC;

SELECT c.customer_id, AVG(p.amount) 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
GROUP BY c.customer_id;

SELECT f.title, l.name 
FROM film f 
JOIN language l ON f.language_id = l.language_id;

SELECT f.title 
FROM film f 
JOIN language l ON f.language_id = l.language_id 
WHERE l.name = 'English';

SELECT title, language_id FROM film;

SELECT f.title, l.name 
FROM film f 
JOIN language l ON f.language_id = l.language_id;

SELECT f.title, l.name 
FROM film f 
JOIN language l ON f.language_id = l.language_id 
ORDER BY f.title ASC;

SELECT f.title, i.inventory_id 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id;

SELECT DISTINCT f.title 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id 
WHERE i.store_id = 1;

SELECT DISTINCT f.title 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id 
WHERE i.store_id = 2;

SELECT f.title, COUNT(i.inventory_id) 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id 
GROUP BY f.film_id, f.title;

SELECT DISTINCT f.title, i.store_id 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id;

SELECT f.title, i.inventory_id 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id 
ORDER BY f.title ASC;

SELECT s.first_name, s.last_name, p.amount 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id;

SELECT s.first_name, s.last_name, p.payment_date 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id;

SELECT s.first_name, s.last_name, p.amount 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id 
WHERE p.amount > 5;

SELECT s.staff_id, SUM(p.amount) 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id 
GROUP BY s.staff_id;

SELECT s.staff_id, COUNT(p.payment_id) 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id 
GROUP BY s.staff_id;

SELECT s.staff_id, SUM(p.amount) 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id 
GROUP BY s.staff_id 
HAVING SUM(p.amount) > 3000;

SELECT c.name, fc.film_id 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id;

SELECT DISTINCT c.name, c.category_id 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id;

SELECT c.name, fc.film_id 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id;

SELECT DISTINCT c.name 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id 
ORDER BY c.name ASC;

SELECT c.name, COUNT(fc.film_id) 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id 
GROUP BY c.category_id, c.name;



Part 10:

SELECT * FROM film ORDER BY rental_rate DESC LIMIT 5;

SELECT customer_id, SUM(amount) AS total 
FROM payment 
GROUP BY customer_id 
ORDER BY total DESC 
LIMIT 10;

SELECT rating, COUNT(*) AS count 
FROM film 
GROUP BY rating 
HAVING count > 50 
ORDER BY count DESC;

SELECT rating, AVG(rental_rate) AS avg_rate 
FROM film 
GROUP BY rating 
HAVING avg_rate > 2;

SELECT * FROM payment WHERE amount > 5 ORDER BY amount DESC;

SELECT customer_id, SUM(amount) AS total 
FROM payment 
GROUP BY customer_id 
HAVING total > 150;

SELECT customer_id, COUNT(*) AS rental_count 
FROM rental 
GROUP BY customer_id 
HAVING rental_count > 20;

SELECT staff_id, SUM(amount) AS total 
FROM payment 
GROUP BY staff_id 
ORDER BY total DESC 
LIMIT 5;

SELECT rental_duration, COUNT(*) AS count 
FROM film 
GROUP BY rental_duration 
ORDER BY count DESC;

SELECT rating, AVG(length) AS avg_len 
FROM film 
GROUP BY rating 
HAVING avg_len > 90;

SELECT * FROM film ORDER BY replacement_cost DESC LIMIT 10;

SELECT customer_id, COUNT(*) AS count 
FROM payment 
GROUP BY customer_id 
ORDER BY count DESC;

SELECT customer_id, AVG(amount) AS avg_amt 
FROM payment 
GROUP BY customer_id 
HAVING avg_amt > 4 
ORDER BY avg_amt DESC;

SELECT * FROM film ORDER BY replacement_cost DESC LIMIT 10;

SELECT rating, COUNT(*) AS count 
FROM film 
GROUP BY rating 
HAVING count > 70;

SELECT staff_id, SUM(amount) AS total, COUNT(*) AS count 
FROM payment 
GROUP BY staff_id 
HAVING count > 100;

SELECT c.first_name, c.last_name, SUM(p.amount) AS total 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
GROUP BY c.customer_id, c.first_name, c.last_name 
ORDER BY total DESC 
LIMIT 10;

SELECT f.title, l.name 
FROM film f 
JOIN language l ON f.language_id = l.language_id 
WHERE f.rental_rate > 2;

SELECT f.title, i.inventory_id 
FROM film f 
JOIN inventory i ON f.film_id = i.film_id 
WHERE i.store_id = 1 
ORDER BY f.title ASC;

SELECT c.name, COUNT(fc.film_id) AS count 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id 
GROUP BY c.category_id, c.name 
HAVING count > 50;

SELECT c.first_name, c.last_name, COUNT(p.payment_id) AS count 
FROM customer c 
JOIN payment p ON c.customer_id = p.customer_id 
GROUP BY c.customer_id, c.first_name, c.last_name 
HAVING count > 10;

SELECT s.first_name, s.last_name, AVG(p.amount) AS avg_amt 
FROM staff s 
JOIN payment p ON s.staff_id = p.staff_id 
GROUP BY s.staff_id, s.first_name, s.last_name 
ORDER BY avg_amt DESC;

SELECT customer_id, COUNT(*) AS count 
FROM rental 
GROUP BY customer_id 
ORDER BY count DESC 
LIMIT 5;

SELECT rating, rental_rate, COUNT(*) 
FROM film 
GROUP BY rating, rental_rate;

SELECT customer_id, staff_id, SUM(amount) 
FROM payment 
GROUP BY customer_id, staff_id;



