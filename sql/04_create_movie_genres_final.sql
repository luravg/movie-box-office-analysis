-- Step 4: one row per movie per genre.
-- A movie with three genres appears three times, so NEVER add counts across
-- genres. Use movies_final for any total.
-- Only the 13 genres with enough movies are kept (History, War, Music,
-- Western, Documentary and Foreign were dropped for being too small).

DROP TABLE IF EXISTS movie_genres_final;

CREATE TABLE movie_genres_final AS
SELECT
    m.id,
    m.title,
    m.release_year,
    m.release_month,
    m.season,
    m.budget,
    m.revenue,
    m.roi,
    m.budget_tier,
    m.is_hit,
    m.runtime_group,
    m.vote_average,
    m.is_sequel,
    m.director,
    json_extract(g.value, '$.name') AS genre
FROM movies_final AS m,
     json_each(m.genres) AS g
WHERE json_extract(g.value, '$.name') IN (
    'Drama', 'Comedy', 'Thriller', 'Action', 'Adventure', 'Romance', 'Crime',
    'Science Fiction', 'Family', 'Fantasy', 'Horror', 'Mystery', 'Animation'
);

-- Expected: 7498 rows
SELECT COUNT(*) AS movie_genres_final_rows FROM movie_genres_final;
