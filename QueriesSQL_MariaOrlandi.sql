USE sakila;

-- 1) Apellidos distintos de actores
SELECT COUNT(DISTINCT last_name) AS distinct_actor_last_names
FROM actor;

-- 2) Idiomas originales distintos (por language_id en film)
SELECT COUNT(DISTINCT language_id) AS distinct_film_languages
FROM film;

-- 3) Películas con rating PG-13
SELECT COUNT(*) AS films_pg13
FROM film
WHERE rating = 'PG-13';

-- 4) Top 10 películas más largas de 2006
SELECT title, length
FROM film
WHERE release_year = 2006
ORDER BY length DESC, title
LIMIT 10;

-- 5) Días de operación (entre primer y último alquiler)
SELECT DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_running
FROM rental;

-- 6) Info de alquiler + mes y nombre del día (20 filas)
SELECT rental_id, rental_date, customer_id, staff_id,
       MONTH(rental_date) AS month_num,
       DAYNAME(rental_date) AS weekday_name
FROM rental
LIMIT 20;

-- 7) day_type: weekend/workday (20 filas)
SELECT rental_id, rental_date,
       CASE WHEN DAYOFWEEK(rental_date) IN (1,7) THEN 'weekend'
            ELSE 'workday' END AS day_type
FROM rental
LIMIT 20;

-- 8) Alquileres en el último mes de actividad
SELECT COUNT(*) AS rentals_last_month
FROM rental
WHERE DATE_FORMAT(rental_date,'%Y-%m') =
      (SELECT DATE_FORMAT(MAX(rental_date),'%Y-%m') FROM rental);

-- 9) Nº de películas por categoría
SELECT c.name AS category, COUNT(*) AS films_in_category
FROM film_category fc
JOIN category c USING (category_id)
GROUP BY c.category_id, c.name
ORDER BY films_in_category DESC;

-- 10) Ingresos totales por cliente
SELECT customer_id, SUM(amount) AS total_revenue
FROM payment
GROUP BY customer_id
ORDER BY total_revenue DESC;

-- 11) Películas estrenadas por año
SELECT release_year, COUNT(*) AS films_per_year
FROM film
GROUP BY release_year;

-- 12) Nº de actores por película
SELECT f.title, COUNT(*) AS actor_count
FROM film_actor fa
JOIN film f USING (film_id)
GROUP BY f.film_id, f.title
ORDER BY actor_count DESC, f.title;

-- 13) Pago promedio por tienda
SELECT s.store_id, AVG(p.amount) AS avg_payment
FROM payment p
JOIN staff s USING (staff_id)
GROUP BY s.store_id;

-- 14) Categorías con más de 10 películas
SELECT c.name, COUNT(*) AS films_in_category
FROM film_category fc
JOIN category c USING (category_id)
GROUP BY c.category_id, c.name
HAVING COUNT(*) > 10
ORDER BY films_in_category DESC;

-- 15) Clientes con más de 5 pagos
SELECT customer_id, COUNT(*) AS payments_count
FROM payment
GROUP BY customer_id
HAVING COUNT(*) > 5
ORDER BY payments_count DESC;

-- 16) Años con pago promedio > 20
SELECT YEAR(payment_date) AS year, AVG(amount) AS avg_payment
FROM payment
GROUP BY YEAR(payment_date)
HAVING AVG(amount) > 20
ORDER BY year;

-- 17) Películas con más de 3 actores
SELECT f.title, COUNT(*) AS actor_count
FROM film_actor fa
JOIN film f USING (film_id)
GROUP BY f.film_id, f.title
HAVING COUNT(*) > 3
ORDER BY actor_count DESC, f.title;

-- 18) Clasificaciones (ratings) distintas
SELECT DISTINCT rating
FROM film
ORDER BY rating;

-- 19) Años de lanzamiento (release_year) distintos
SELECT DISTINCT release_year
FROM film
ORDER BY release_year;

-- 20) Títulos con 'ARMAGEDDON'
SELECT title FROM film WHERE title LIKE '%ARMAGEDDON%';

-- 21) Títulos con 'APOLLO'
SELECT title FROM film WHERE title LIKE '%APOLLO%';

-- 22) Títulos que TERMINAN en 'APOLLO'
SELECT title FROM film WHERE title LIKE '%APOLLO';

-- 23) Títulos con la palabra 'DATE'
SELECT title FROM film WHERE title LIKE '%DATE%';

-- 24) Top 10 títulos más largos
SELECT title, CHAR_LENGTH(title) AS title_len
FROM film
ORDER BY title_len DESC, title
LIMIT 10;

-- 25) Top 10 películas más largas (duración)
SELECT title, length
FROM film
ORDER BY length DESC, title
LIMIT 10;

-- 26) ¿Cuántas películas incluyen 'Behind the Scenes'?
SELECT COUNT(*) AS films_with_bts
FROM film
WHERE FIND_IN_SET('Behind the Scenes', special_features);

-- 27) Lista de películas ordenadas por año y título
SELECT title, release_year
FROM film
ORDER BY release_year, title;