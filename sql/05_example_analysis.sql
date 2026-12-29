-- Example queries behind the dashboard. SQLite has no MEDIAN(), so the
-- dashboard computes medians in the browser; hit rates are plain averages.

-- Hit rate by release month (all movies)
SELECT release_month,
       COUNT(*)                              AS movies,
       ROUND(100.0 * AVG(is_hit), 1)         AS hit_rate_pct
FROM movies_final
GROUP BY release_month
ORDER BY release_month;

-- Hit rate by month inside each budget tier
SELECT budget_tier, release_month,
       COUNT(*)                              AS movies,
       ROUND(100.0 * AVG(is_hit), 1)         AS hit_rate_pct
FROM movies_final
GROUP BY budget_tier, release_month
ORDER BY budget_tier, release_month;

-- Hit rate by genre inside each budget tier (a movie counts once per genre)
SELECT genre, budget_tier,
       COUNT(*)                              AS movies,
       ROUND(100.0 * AVG(is_hit), 1)         AS hit_rate_pct
FROM movie_genres_final
GROUP BY genre, budget_tier
ORDER BY genre, budget_tier;

-- Hit rate by runtime group inside each budget tier
SELECT budget_tier, runtime_group,
       COUNT(*)                              AS movies,
       ROUND(100.0 * AVG(is_hit), 1)         AS hit_rate_pct
FROM movies_final
GROUP BY budget_tier, runtime_group
ORDER BY budget_tier, runtime_group;

-- Directors with five or more movies, best hit rate first
SELECT director,
       COUNT(*)                              AS movies,
       ROUND(100.0 * AVG(is_hit), 1)         AS hit_rate_pct,
       ROUND(AVG(revenue) / 1000000.0, 1)    AS avg_revenue_m
FROM movies_final
WHERE director IS NOT NULL
GROUP BY director
HAVING COUNT(*) >= 5
ORDER BY hit_rate_pct DESC, movies DESC
LIMIT 10;
