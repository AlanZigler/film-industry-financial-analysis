-- ANÁLISIS 12 — Popularidad por segmento de presupuesto

SELECT
m.budget_category,
COUNT(*) AS total_movies,
AVG(r.popularity) AS avg_popularity,
AVG(r.vote_average) AS avg_rating
FROM ratings r
JOIN movies m
ON r.movie_id = m.movie_id
GROUP BY m.budget_category
ORDER BY avg_popularity DESC;
