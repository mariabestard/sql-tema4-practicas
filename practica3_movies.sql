-- =====================================================================
-- Tema 4 · Práctica 3 · ORDER BY, DISTINCT, BETWEEN, IN, NOT,
-- tratamiento de NULL (IFNULL / COALESCE / IS NULL) y OR
-- Base de datos: moviebig.db (tabla movies)
-- Solo usa funciones estándar: funciona en SQLite y en MySQL.
--
-- Columnas de la tabla usadas:
--   id                    -> id de la película
--   production_countries  -> país(es) de producción
--   production_companies  -> compañía(s) productora(s)
--   original_language     -> idioma original
--   original_title        -> título original
--   title                 -> título (traducido)
--   homepage              -> página web oficial
--   release_date          -> fecha de estreno
-- =====================================================================

-- ---------------------------------------------------------------------
-- EJERCICIO 1
-- Películas más populares producidas en Estados Unidos.
-- ---------------------------------------------------------------------
SELECT id, title, popularity, vote_average, release_date, production_countries
FROM movies
WHERE production_countries LIKE '%United States%'
ORDER BY popularity DESC;

-- ---------------------------------------------------------------------
-- EJERCICIO 2
-- Películas de EE. UU. con valoración media <= 5,
-- ordenadas por número de votos descendente.
-- ---------------------------------------------------------------------
SELECT id, title, popularity, vote_average, vote_count, production_countries
FROM movies
WHERE production_countries LIKE '%United States%'
  AND vote_average <= 5
ORDER BY vote_count DESC;

-- ---------------------------------------------------------------------
-- EJERCICIO 3
-- Películas japonesas estrenadas de noche (entre las 22:00 y las 05:00).
-- El intervalo cruza la medianoche, así que no sirve un único BETWEEN:
-- se combinan dos condiciones con OR (entre paréntesis para no romper el AND).
-- Nota: en moviebig.db la columna release_date solo guarda la fecha
-- (AAAA-MM-DD), sin hora, por lo que TIME() devuelve 00:00:00 en todas
-- y salen todas las películas japonesas. La consulta es correcta para
-- una tabla en la que release_date sí incluya la hora.
-- ---------------------------------------------------------------------
SELECT id,
       title,
       popularity,
       vote_average,
       DATE(release_date) AS fecha_estreno,
       TIME(release_date) AS hora_estreno,
       production_countries
FROM movies
WHERE production_countries LIKE '%Japan%'
  AND (TIME(release_date) >= '22:00:00'
       OR TIME(release_date) <= '05:00:00');

-- ---------------------------------------------------------------------
-- EJERCICIO 4
-- Películas de Japón, China, India o Corea, ordenadas por país y fecha.
-- ---------------------------------------------------------------------
SELECT id, title, release_date, vote_average, popularity, production_countries
FROM movies
WHERE production_countries LIKE '%Japan%'
   OR production_countries LIKE '%China%'
   OR production_countries LIKE '%India%'
   OR production_countries LIKE '%Korea%'
ORDER BY production_countries ASC, release_date ASC;

-- ---------------------------------------------------------------------
-- EJERCICIO 5
-- NombreFinal = título original; si es NULL, el título traducido;
-- si ambos son NULL, 'Sin título'.
-- ---------------------------------------------------------------------
SELECT production_countries,
       original_language,
       title,
       COALESCE(original_title, title, 'Sin título') AS NombreFinal
FROM movies
ORDER BY production_countries ASC;

-- ---------------------------------------------------------------------
-- EJERCICIO 6
-- Películas relacionadas con España por país de producción
-- o por nombre de la compañía productora.
-- En moviebig.db los países están en inglés ("Spain"), así que se busca
-- tanto "España" como "Spain".
-- ---------------------------------------------------------------------
SELECT title, production_countries, original_language, homepage, vote_average
FROM movies
WHERE production_countries LIKE '%España%'
   OR production_companies LIKE '%España%'
   OR production_countries LIKE '%Spain%'
   OR production_companies LIKE '%Spain%';
