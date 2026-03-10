-- ANÁLISIS 11 — Relación ROI y valoración

SELECT
ROUND(r.vote_average,1) AS rating,
COUNT(*) AS total_movies,
AVG(f.roi) AS avg_roi
FROM ratings r
JOIN financials f
ON r.movie_id = f.movie_id
GROUP BY rating
ORDER BY rating;
