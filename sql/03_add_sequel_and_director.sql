-- Step 3: add two columns that come from JSON text.
-- is_sequel: 1 if TMDB tagged the movie with the keyword "sequel".
--            Only 87 movies carry the tag, so it understates real sequels.
-- director : first person credited with the job "Director" in the credits file.
--
-- json_each() turns a JSON list into rows we can search;
-- json_extract() reads one field out of one JSON object.

ALTER TABLE movies_final ADD COLUMN is_sequel INTEGER;

UPDATE movies_final
SET is_sequel = CASE
    WHEN EXISTS (
        SELECT 1
        FROM json_each(movies_final.keywords) AS k
        WHERE json_extract(k.value, '$.name') = 'sequel'
    ) THEN 1 ELSE 0
END;

ALTER TABLE movies_final ADD COLUMN director TEXT;

UPDATE movies_final
SET director = (
    SELECT json_extract(c.value, '$.name')
    FROM tmdb_5000_credits AS cr,
         json_each(cr.crew) AS c
    WHERE cr.movie_id = movies_final.id
      AND json_extract(c.value, '$.job') = 'Director'
    LIMIT 1
);

-- Quick checks: sequel flag split, and movies missing a director (expected 2)
SELECT is_sequel, COUNT(*) AS movies, ROUND(100.0 * AVG(is_hit), 1) AS hit_rate_pct
FROM movies_final GROUP BY is_sequel;

SELECT COUNT(*) AS missing_director FROM movies_final WHERE director IS NULL;
