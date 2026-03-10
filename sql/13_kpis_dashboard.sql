-- QUERY POWER BI — KPIs principales

SELECT
COUNT(*) AS total_movies,
AVG(budget) AS avg_budget,
AVG(revenue) AS avg_revenue,
AVG(profit) AS avg_profit,
AVG(roi) AS avg_roi,
AVG(vote_average) AS avg_rating,
AVG(popularity) AS avg_popularity
FROM financials f
JOIN ratings r
ON f.movie_id = r.movie_id;
