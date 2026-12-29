-- Step 1: clean the raw movie table.
-- Input : tmdb_5000_movies (imported from the Kaggle CSV)
-- Output: movies_clean (one row per movie, usable money data, 1980-2016)
--
-- Kept: budget of at least $1M, revenue above 0, a valid release date,
--       released between 1980 and 2016 (2017 is likely an incomplete year).
-- Added: release_year, release_month, roi (return multiple = revenue / budget).

DROP TABLE IF EXISTS movies_clean;

CREATE TABLE movies_clean AS
SELECT
    id,
    title,
    CAST(strftime('%Y', release_date) AS INTEGER) AS release_year,
    CAST(strftime('%m', release_date) AS INTEGER) AS release_month,
    budget,
    revenue,
    revenue * 1.0 / budget AS roi,
    runtime,
    vote_average,
    vote_count,
    genres,      -- JSON text, e.g. [{"id": 28, "name": "Action"}, ...]
    keywords     -- JSON text, used later to flag sequels
FROM tmdb_5000_movies
WHERE budget >= 1000000
  AND revenue > 0
  AND release_date IS NOT NULL
  AND release_date <> ''
  AND CAST(strftime('%Y', release_date) AS INTEGER) BETWEEN 1980 AND 2016;

-- Expected: 2947 rows
SELECT COUNT(*) AS movies_clean_rows FROM movies_clean;
