-- QUERY FINAL — Tabla analítica para Power BI

CREATE TABLE analytics_movies AS
SELECT

m.movie_id,
m.title,
m.release_year,
m.budget_category,

f.budget,
f.revenue,
f.budget_adj,
f.revenue_adj,
f.profit,
f.roi,
f.revenue_budget_ratio,

r.vote_average,
r.vote_count,
r.popularity

FROM movies m
JOIN financials f
ON m.movie_id = f.movie_id
JOIN ratings r
ON m.movie_id = r.movie_id;
