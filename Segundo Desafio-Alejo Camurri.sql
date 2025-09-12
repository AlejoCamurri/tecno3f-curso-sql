
-- Tabla Film

/* 1. Mostrar el número total de películas  */
SELECT count(*) FROM sakila.film;

/* 2. Mostrar la duración promedio de todas las películas */
SELECT avg(length) FROM sakila.film;

/* 3. Mostrar la duración máxima de una película */
SELECT MAX(length) FROM sakila.film;

/* 7. Mostrar la duración mínima de una película  */
SELECT MIN(length) FROM sakila.film;

/* 5. Mostrar el costo de reemplazo promedio */
SELECT AVG(replacement_cost) FROM sakila.film;

/* 6. Mostrar el costo de reemplazo máximo  */
SELECT MAX(replacement_cost) FROM sakila.film;

/* 7. Mostrar el costo de reemplazo mínimo */
SELECT MIN(replacement_cost) FROM sakila.film;

/* 8. Mostrar películas por rating  */
SELECT COUNT(*) AS 'Total por rating', rating FROM sakila.film
GROUP BY rating;

/* 9. Duración promedio por rating*/
SELECT AVG(length) AS 'duración promedio por rating', rating FROM sakila.film
GROUP BY rating;

/* 10. Costo de reemplazo promedio por rating*/
SELECT AVG(replacement_cost) AS 'costo de reemplazo promedio por rating', rating FROM sakila.film
GROUP BY rating;

-- Tabla customer

/* 1. Mostrar el número total de clientes  */
SELECT COUNT(*) FROM sakila.customer;

/* 2. Mostrar  los clientes activos vs inactivos */

-- ?

/* 3. Mostrar clientes por store_id */
SELECT COUNT(*) AS 'Total clientes por tienda', Tienda FROM sakila.customer
GROUP BY Tienda;

-- Tabla Rental

/* 1. Mostrar número total de rentas */
SELECT COUNT(*) AS 'total rentas' FROM sakila.rental;

/* 2. Mostrar rentas por año */
SELECT COUNT(*) AS 'Total rentas por año', rental_date FROM sakila.rental
GROUP BY year(rental_date);

/* 3. Mostrar rentas por mes (todos los años) */
SELECT COUNT(*) AS 'Total rentas por mes', rental_date FROM sakila.rental
GROUP BY month(rental_date);

/* 4. Mostrar rentas por día de la semana */
SELECT COUNT(*) AS 'total rentas por día', rental_date FROM sakila.rental
GROUP BY day(rental_date);

/* 5. Mostrar rentas por trimestre del año */
SELECT COUNT(*) AS 'Total rentas por trimestre', QUARTER(rental_date) AS 'trimestre' FROM sakila.rental
GROUP BY trimestre;

/* 6. Mostrar rentas por hora del día */
SELECT COUNT(*) AS 'total rentas por hora del dia', HOUR(rental_date) AS 'hora_del_dia' FROM sakila.rental
GROUP BY hora_del_dia;

/* 7. Mostrar días con más rentas (top 10) */
SELECT DAY(rental_date) AS 'Dia', COUNT(*) AS 'total_rentas' FROM sakila.rental
GROUP BY Dia ORDER BY total_rentas DESC
LIMIT 10;

/* 8. Mostrar rentas por día de la semana y hora combinados */
SELECT DAY(rental_date) AS 'dia', HOUR(rental_date) AS 'hora', COUNT(*) AS 'Total rentas' FROM sakila.rental
GROUP BY dia, hora;

-- Tabla Payment

/* 1. Mostrar monto total de pagos */
SELECT COUNT(*) AS 'total_pagos' FROM sakila.payment;

/* 2. Mostrar pago promedio */
SELECT AVG(amount) AS 'pago_promedio' FROM sakila.payment;

/* 3. Mostrar pago máximo */
SELECT MAX(amount) AS 'pago_maximo' FROM sakila.payment;

/* 4. Mostrar pago mínimo */
SELECT MIN(amount) AS 'pago_minimo' FROM sakila.payment;

/* 5. Mostrar pagos por año */
SELECT YEAR(payment_date) AS 'anio', COUNT(*) AS 'total_pagos' FROM sakila.payment
GROUP BY anio;

/* 6. Mostrar pagos por mes (todos los años) */
SELECT MONTH(payment_date) AS 'mes', COUNT(*) AS 'total_pagos' FROM sakila.payment
GROUP BY mes;

/* 7. Mostrar total de pagos por método (staff_id) */
SELECT staff_id, COUNT(*) AS 'total_pagos' FROM sakila.payment
GROUP BY staff_id;


-- Tabla Actor

/* 1. Mostrar número total de actores*/
SELECT COUNT(*) AS 'total actores' FROM sakila.actor;

/* 2. Mostrar conteo de apellidos únicos */
SELECT DISTINCT COUNT(last_name) AS 'total apellidos unicos', last_name AS 'apellido' FROM sakila.actor
GROUP BY apellido;

/* 3. Mostrar apellidos más comunes */
SELECT last_name AS 'apellido', COUNT(*) AS 'cantidad' FROM sakila.actor
GROUP BY apellido
ORDER BY cantidad DESC;



-- Tabla Inventory

/* 1. Mostrar total de películas en inventario*/
SELECT COUNT(*) AS 'total peliculas' FROM sakila.inventory;

/* 2. Mostrar películas por tienda */
SELECT store_id AS 'tienda', COUNT(*) AS 'total_peliculas' FROM sakila.inventory
GROUP BY tienda;

/* 3. Mostrar películas únicas por tienda */
SELECT store_id AS 'tienda', COUNT(DISTINCT film_id) AS 'total_peliculas_unicas' FROM sakila.inventory
GROUP BY tienda;

-- Like

/* 1. Películas que empiezan con 'A*/
SELECT title AS peliculas FROM sakila.film
WHERE title LIKE 'A%';

/* 2. Películas que terminan con 'LOVE'*/
SELECT title AS peliculas FROM sakila.film
WHERE title LIKE '%LOVE';

/* 3. Películas que contienen 'DOG' en cualquier parte */
SELECT title AS peliculas FROM sakila.film
WHERE title LIKE '%DOG%';

/* 4. Actores cuyo apellido tiene segunda letra 'A' */
SELECT last_name AS apellido FROM sakila.actor
WHERE last_name LIKE '_A%';

/* 5. Películas con título que tiene 'S' como tercera letra */
SELECT title AS peliculas FROM sakila.film
WHERE title LIKE '__S%';


-- Rlike

/* 1. Películas que empiezan con vocal */
SELECT title AS peliculas FROM sakila.film
WHERE title RLIKE '^[A,E,I,O,U]';

/* 2. Películas con números en el título */
SELECT title AS peliculas FROM sakila.film
WHERE title RLIKE '[0-9]';

/* 3. Actores con apellido que tiene doble letra */
SELECT last_name AS apellido FROM sakila.actor
WHERE last_name RLIKE '(.)\\1';


/* 4. Películas con título que contiene al menos 2 palabras de 4 letras */
SELECT title AS peliculas FROM sakila.film
WHERE title RLIKE '\\b\\w(4)\\b.*\\b\\w(4)\\b';

/* 5. Películas con título que tiene patrón vocal-consonante-vocal */
SELECT title AS peliculas
FROM sakila.film
WHERE title RLIKE '[AEIOU][^AEIOU][AEIOU]';

practica2.sql

Displaying practica2.sql.