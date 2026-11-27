-- =====================================================================
-- Tema 4 · Práctica 2 · Consultas SELECT con funciones de fecha,
-- texto y números
-- Base de datos: moviebig.db (tabla movies)
-- Solo usa funciones estándar: funciona en SQLite y en MySQL.
-- =====================================================================

-- ---------------------------------------------------------------------
-- EJERCICIO 1
-- Películas "fracaso": estrenadas y cuyos ingresos no superan el presupuesto.
-- ---------------------------------------------------------------------
SELECT title, revenue, budget
FROM movies
WHERE status = 'Released'
  AND revenue <= budget;

-- ---------------------------------------------------------------------
-- EJERCICIO 2
-- Saga "Terminator", sin distinguir mayúsculas/minúsculas.
-- ---------------------------------------------------------------------
SELECT title, release_date
FROM movies
WHERE UPPER(title) LIKE '%TERMINATOR%';

-- ---------------------------------------------------------------------
-- EJERCICIO 3
-- Películas de más de 2 horas (120 minutos).
-- ---------------------------------------------------------------------
SELECT title, runtime, vote_average
FROM movies
WHERE runtime > 120;

-- ---------------------------------------------------------------------
-- EJERCICIO 4
-- Películas que no han sido estrenadas.
-- ---------------------------------------------------------------------
SELECT title, status, budget
FROM movies
WHERE status <> 'Released';

-- ---------------------------------------------------------------------
-- EJERCICIO 5
-- Bien valoradas (> 7) y con "god" en el resumen (god / God / GOD).
-- ---------------------------------------------------------------------
SELECT title, vote_average, overview
FROM movies
WHERE vote_average > 7
  AND LOWER(overview) LIKE '%god%';

-- ---------------------------------------------------------------------
-- EJERCICIO 6
-- Más de 1000 votos y promedio no superior a 5.
-- ---------------------------------------------------------------------
SELECT title, vote_count, vote_average, release_date
FROM movies
WHERE vote_count > 1000
  AND vote_average <= 5;

-- ---------------------------------------------------------------------
-- EJERCICIO 7
-- Popularidad > 100 y "alien" en el resumen (considerando mayúsculas).
-- ---------------------------------------------------------------------
SELECT title, popularity, release_date, vote_average
FROM movies
WHERE popularity > 100
  AND LOWER(overview) LIKE '%alien%';

-- ---------------------------------------------------------------------
-- EJERCICIO 8
-- Estrenadas antes del 01/01/1980.
-- ---------------------------------------------------------------------
SELECT title, vote_average, release_date
FROM movies
WHERE release_date < '1980-01-01';

-- ---------------------------------------------------------------------
-- EJERCICIO 9
-- Tagline de más de 100 caracteres.
-- ---------------------------------------------------------------------
SELECT title, LENGTH(tagline) AS longitud_tagline, popularity, tagline
FROM movies
WHERE LENGTH(tagline) > 100;

-- ---------------------------------------------------------------------
-- EJERCICIO 10
-- Duración de una hora o menos, excluyendo las que tienen runtime = 0
-- (duración no registrada).
-- ---------------------------------------------------------------------
SELECT title, release_date, runtime, vote_average
FROM movies
WHERE runtime <= 60
  AND runtime > 0;
