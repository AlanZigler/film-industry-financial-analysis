-- ANÁLISIS 9 — Beneficio promedio por segmento

SELECT
m.budget_category,
COUNT(*) AS total_movies,
AVG(f.profit) AS avg_profit
FROM financials f
JOIN movies m
ON f.movie_id = m.movie_id
GROUP BY m.budget_category
ORDER BY avg_profit DESC;
