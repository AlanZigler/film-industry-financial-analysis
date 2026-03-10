-- QUERY POWER BI — Métricas por año

SELECT
m.release_year,
COUNT(*) AS total_movies,
AVG(f.budget_adj) AS avg_budget_adj,
AVG(f.revenue_adj) AS avg_revenue_adj,
AVG(f.roi) AS avg_roi
FROM movies m
JOIN financials f
ON m.movie_id = f.movie_id
GROUP BY m.release_year
ORDER BY m.release_year;
