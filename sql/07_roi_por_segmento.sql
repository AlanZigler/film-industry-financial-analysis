-- ANÁLISIS 7 — ROI promedio por segmento

SELECT
m.budget_category,
COUNT(*) AS total_movies,
AVG(f.roi) AS avg_roi,
AVG(f.revenue_budget_ratio) AS avg_revenue_ratio
FROM financials f
JOIN movies m
ON f.movie_id = m.movie_id
GROUP BY m.budget_category
ORDER BY avg_roi DESC;
