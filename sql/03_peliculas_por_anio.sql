-- ANÁLISIS 3 — Producción de películas por año

SELECT
release_year,
COUNT(*) AS movies_per_year
FROM movies
GROUP BY release_year
ORDER BY release_year;
