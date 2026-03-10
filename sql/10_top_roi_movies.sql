-- ANÁLISIS 10 — Top películas más rentables

SELECT
m.title,
m.release_year,
f.budget,
f.revenue,
f.profit,
f.roi
FROM financials f
JOIN movies m
ON f.movie_id = m.movie_id
ORDER BY f.roi DESC
LIMIT 20;
