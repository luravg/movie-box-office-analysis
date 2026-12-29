-- Step 2: add the grouping columns the dashboard uses.
-- Input : movies_clean
-- Output: movies_final
--
-- season        Winter = Dec-Feb, Spring = Mar-May, Summer = Jun-Aug, Fall = Sep-Nov
-- budget_tier   under $10M / $10M-$50M / over $50M (numbered so they sort in order)
-- is_hit        1 if revenue is at least 3x budget (a common rule of thumb for
--               theatrical profitability), otherwise 0
-- runtime_group under 100 / 100-120 / over 120 minutes

DROP TABLE IF EXISTS movies_final;

CREATE TABLE movies_final AS
SELECT
    id,
    title,
    release_year,
    release_month,
    CASE
        WHEN release_month IN (12, 1, 2) THEN 'Winter'
        WHEN release_month IN (3, 4, 5)  THEN 'Spring'
        WHEN release_month IN (6, 7, 8)  THEN 'Summer'
        ELSE 'Fall'
    END AS season,
    budget,
    revenue,
    roi,
    CASE
        WHEN budget < 10000000 THEN '1. Under $10M'
        WHEN budget < 50000000 THEN '2. $10M-$50M'
        ELSE '3. Over $50M'
    END AS budget_tier,
    CASE WHEN revenue >= 3 * budget THEN 1 ELSE 0 END AS is_hit,
    runtime,
    CASE
        WHEN runtime IS NULL OR runtime = 0 THEN 'Unknown'
        WHEN runtime < 100 THEN '1. Under 100 min'
        WHEN runtime <= 120 THEN '2. 100-120 min'
        ELSE '3. Over 120 min'
    END AS runtime_group,
    vote_average,
    vote_count,
    genres,
    keywords
FROM movies_clean;

SELECT COUNT(*) AS movies_final_rows FROM movies_final;
