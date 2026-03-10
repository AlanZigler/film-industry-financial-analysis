-- ANÁLISIS 2 — Rango de años del dataset

SELECT
MIN(release_year) AS first_year,
MAX(release_year) AS last_year
FROM movies;
