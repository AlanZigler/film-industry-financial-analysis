-- ANÁLISIS 8 — Ingresos por segmento

SELECT
m.budget_category,
COUNT(*) AS total_movies,
AVG(f.revenue) AS avg_revenue,
AVG(f.revenue_adj) AS avg_revenue_adj
FROM financials f
JOIN movies m
ON f.movie_id = m.movie_id
GROUP BY m.budget_category
ORDER BY avg_revenue_adj DESC;
