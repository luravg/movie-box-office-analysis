# What makes a movie a hit? Timing, budget and genre

**Live interactive dashboard: https://lauravgarcia.com/projects/hitmovies/**

An analysis of 2,947 movies released between 1980 and 2016, built to answer one question: **does *when* a movie is released matter, or do budget and genre matter more?**

## Key findings

- **Overall, 36.7% of movies were hits** (revenue at least 3x budget).
- **Timing matters, mostly for mid and big budgets.** June releases hit most often (46.3%), September least (27.2%). Big-budget (over $50M) January releases hit only about 12% of the time, against about 43% for May and June. Low-budget movies are less sensitive to timing.
- **Budget matters more than month.** Hit rate falls as budget rises: 46% under $10M, 37% from $10M to $50M, 32% over $50M.
- **Horror leads on hit rate (about 47%) mostly because horror is cheap.** Inside each budget tier, Family and Animation hold up better at higher budgets.
- **Runtime is U-shaped.** Movies over 120 minutes hit most often (about 43%), then under 100 minutes (about 38%), with 100-120 minutes lowest (about 32%). The pattern holds inside every budget tier, but runtime likely reflects the type of film, not a cause.
- **Directors:** among directors with five or more movies, Steven Spielberg has the largest sample (24 movies, about 71% hit rate). Treat this as track record, not proof of a director effect.

## Data

[TMDB 5000 Movies and Credits](https://www.kaggle.com/datasets/tmdb/tmdb-movie-metadata) (Kaggle). Of about 4,800 movies, 3,115 had usable budget, revenue and release date. Restricting to 1980-2016 leaves **2,947**. Audience ratings in the dashboard are the public TMDB `vote_average`.

## Tools

SQLite (queried in VS Code) for cleaning and feature building, then an interactive dashboard in HTML and JavaScript (d3) with all statistics computed in the browser. An earlier version was prototyped in Tableau.

## Method

1. **Clean** (`sql/01`): kept movies with budget of at least $1M, revenue above 0, a valid release date and a 1980-2016 release year. 2017 looks like an incomplete year.
2. **Group** (`sql/02`): seasons (Winter = Dec-Feb, Spring = Mar-May, Summer = Jun-Aug, Fall = Sep-Nov), budget tiers (under $10M / $10M-$50M / over $50M), runtime groups (under 100 / 100-120 / over 120 min) and the hit flag.
3. **Enrich** (`sql/03`): a sequel flag from the TMDB keyword "sequel" and the first credited director, read from JSON text with `json_each()` and `json_extract()`.
4. **Genres** (`sql/04`): one row per movie per genre, keeping the 13 largest genres.
5. **Analyze** (`sql/05`): example queries behind the dashboard.

Run the scripts in order on the two Kaggle tables (`tmdb_5000_movies`, `tmdb_5000_credits`) imported into SQLite. The finished tables are also in `data/`.

## Definitions

- **Hit:** revenue at least 3x budget, a common rule of thumb for theatrical profitability once marketing is considered.
- **Return:** revenue divided by budget. It excludes marketing costs.
- **Median, not mean:** a few blockbusters distort averages. For example, December horror averages $134.7M, but two movies (I Am Legend, The Exorcist) drive that. The median is about $41.8M.
- **Genres overlap.** A movie appears once per genre in `movie_genres_final`, so never add counts across genres. Use `movies_final` for totals.

## Limitations

- Revenue is not adjusted for inflation, and the data spans several eras.
- Movies with no revenue were removed, which flatters low-budget movies. A hit defined relative to budget is also harder for big budgets.
- Many groups are small. Cells with only 2-3 movies are not reliable, so the dashboard shows counts.
- The sequel flag is under-tagged (only 87 movies), and first movies of franchises are not flagged.
- Genre mix may explain part of the seasonal pattern, for example family and animation releases cluster in summer and December.
- This is correlation in a sample of movies that reported budget and revenue, not proof that release date causes a hit.

## Files

| Path | What it is |
|---|---|
| `sql/` | SQL scripts, run in order |
| `data/movies_final.csv` | One row per movie (2,947) |
| `data/movie_genres_final.csv` | One row per movie per genre (7,498) |

Data: TMDB via Kaggle. This product uses the TMDB data but is not endorsed or certified by TMDB.
