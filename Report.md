# Netflix Content Analytics System – Project Report
**Data Wrangling and Visualization – Project #9**
**Team:** Malek Hossam, Zein Eldin Amr, Mariam Tamer, Jomana Sherif
**Tools:** Python (Pandas, NumPy, Matplotlib, Seaborn), SQL (SQLite), Tableau

---

## 1. Problem Statement
Netflix has thousands of movies and TV shows from many countries, but the raw data is messy. It has missing values, dates saved as text, some wrong values, and cells that hold lists ("Actor A, Actor B"). We clean the data, store it in a SQL database, and analyse it to answer:
1. How many Movies and TV Shows are there?
2. How did Netflix grow over the years?
3. Which countries have the most titles?
4. Which genres are the most common?
5. Who is the content for (kids, teens or adults)?
6. Who are the top directors and actors?
7. How long are Netflix movies?

---

## 2. Dataset
**Source:** Netflix Movies and TV Shows (Kaggle): https://www.kaggle.com/datasets/shivamb/netflix-shows
**Cited as:** Shivam Bansal, *Netflix Movies and TV Shows*, Kaggle (data up to September 2021).
**Size:** 8,807 rows, 12 columns (show_id, type, title, director, cast, country, date_added, release_year, rating, duration, listed_in, description).

**Problems found**
- Missing values: director (2,634), cast (825), country (831), date_added (10), rating (4), duration (3).
- 3 rows had the duration ("74 min") written in the rating column.
- `date_added` was text, not a date.
- `duration` was text ("90 min", "2 Seasons").
- `rating` used 14 confusing codes (TV-MA, PG-13, TV-Y7-FV…).
- `country`, `listed_in` (genres), `director` and `cast` held many values in one cell.

**Cleaning**
1. Dropped the `description` column.
2. Removed the 3 rows with a wrong rating.
3. Filled missing `director`, `cast` and `country` with "Unknown".
4. Dropped the few rows with a missing `date_added`, `rating` or `duration`.
5. Removed duplicates.
6. Changed `date_added` from text to a date.

**Transformation**
- New columns `year_added` and `month_added` (taken from `date_added`).
- `duration` changed to a number (90 = minutes for movies, 2 = seasons for TV shows).
- Kept only the **first** country of each title.
- **Rating → Audience:** mapped the 14 rating codes to 4 simple groups (Kids, Teens, Adults, Not Rated), then dropped `rating`.
- **Split the lists:** `str.split(', ')` + `explode()` gave one row per genre and one row per person (the `genres` and `people` tables).
- Outliers: checked movie duration with a boxplot. Very short and very long movies are real, so we kept them.
- Normalization: min-max scaling of movie duration, done with NumPy and again with scikit-learn's `MinMaxScaler` (same result). `np.where` labels movies over 120 minutes as "Long".
- Encoding: `pd.get_dummies` on `audience`.
- Aggregation: `groupby` to count Movies and TV Shows added each year, and to get the average movie duration per audience (Teens 109.8 min, Kids 85.9 min).

**Result:** 8,790 clean titles, 70,987 people rows and 19,294 genre rows, with no missing values.

---

## 3. SQL Database Design
Database: `netflix.db` (SQLite) with 3 tables:

**netflix**: one row for each title

| Column | Type |
|---|---|
| show_id (PK) | VARCHAR |
| type | VARCHAR |
| title | VARCHAR |
| country | VARCHAR |
| date_added | DATE |
| release_year | INT |
| audience | VARCHAR (Kids, Teens, Adults, Not Rated) |
| duration | INT |
| year_added | INT |
| month_added | VARCHAR |

**people**: one row for each person in a title

| Column | Type |
|---|---|
| show_id (FK → netflix) | VARCHAR |
| name | VARCHAR |
| role | VARCHAR (Actor / Director) |

**genres**: one row for each genre of a title

| Column | Type |
|---|---|
| show_id (FK → netflix) | VARCHAR |
| genre | VARCHAR |

**Relationships** (both one-to-many, through `show_id`):
- one title has many people: `netflix.show_id` → `people.show_id`
- one title has many genres: `netflix.show_id` → `genres.show_id`

**Why 3 tables?** A cell like "Dramas, Comedies" or "Actor A, Actor B" holds a list, and a list can't be counted or joined. Giving each item its own row in its own table fixes this. This is **normalization**.

The tables are created with `CREATE TABLE` and filled with `to_sql`. All SQL is in `sql/netflix.sql`.

---

## 4. Data Analysis (SQL)
| # | Query | Result |
|---|---|---|
| 1 | `SELECT * ... LIMIT 5` | first 5 rows of each table |
| 2 | `SELECT DISTINCT audience` | Kids, Teens, Adults, Not Rated |
| 3 | `WHERE country = 'Egypt'` | Egyptian titles |
| 4 | `WHERE title LIKE 'Love%'` | titles starting with "Love" |
| 5 | `WHERE release_year BETWEEN 2000 AND 2005` | movies from 2000–2005 |
| 6 | `ORDER BY duration DESC LIMIT 10` | longest movie: *Black Mirror: Bandersnatch*, 312 min |
| 7 | `COUNT(*) ... GROUP BY type` | 6,126 movies, 2,664 TV shows |
| 8 | Titles added each year | highest: 2,016 in 2019 |
| 9 | Top 10 countries | US 3,202, India 1,008, UK 627 |
| 10 | Titles per audience | Adults 4,007, Teens 2,647, Kids 2,054 |
| 11 | `AVG(duration)` for movies | 99.6 minutes |
| 12 | Top 10 genres (`genres` table) | International Movies 2,752, Dramas 2,426, Comedies 1,674 |
| 13 | Top 10 directors (`people` table) | Rajiv Chilaka 22, Jan Suter 21, Raúl Campos 19 |
| 14 | Top 5 TV genres (`JOIN netflix + genres`) | International TV Shows 1,349, TV Dramas 762 |
| 15 | Top actors in Egyptian titles (`JOIN netflix + people`) | Hassan Hosny 13, Ahmed Helmy 13 |
| 16 | Dramas added each year (`JOIN netflix + genres`) | peak 564 in 2019 |

---

## 5. Visualizations and Insights
**Python (Matplotlib):** 8 charts in `outputs/`:
- movies vs TV shows (bar)
- titles added per year (line)
- top 10 countries (bar)
- top 10 genres (bar)
- audience (bar)
- top 10 directors (bar)
- movie duration (histogram)
- top 5 genres added per year (line, genre trends over time)

**Tableau:** `tableau/Netflix_Dashboard.twbx` has 6 dashboard pages with a left sidebar menu, a top bar, and global filters for Type and Year Added:
- **Home:** KPI cards (titles, movies, TV shows, countries), growth line, Movies vs TV pie, "Recently Added" list
- **Growth:** titles per year by type, titles by month, release years
- **Countries:** world map and top 10 countries
- **Genres:** top 10 genres, genres split by Movies vs TV, and top 5 genres per year (from the `genres` table)
- **People:** top 10 directors and top 10 actors (from the `people` table)
- **Audience:** audience groups, audience by Movies vs TV, movie length

Clicking any chart filters the rest of that page. Details are in `TABLEAU_GUIDE.md`.

### Key insights
1. Netflix has **8,790 titles**: **70% movies** and **30% TV shows**.
2. Netflix grew fast: **82 titles** added in 2015 and **2,016 in 2019** (the highest year). The data stops in September 2021.
3. The **United States** has the most titles (3,202), then **India** (1,008) and the **UK** (627).
4. **International Movies**, **Dramas** and **Comedies** are the most common genres.
5. **Adults** are the biggest audience: 4,007 titles (46%).
6. The top director is **Rajiv Chilaka** (22 titles), and the most common actor is **Anupam Kher** (43 titles). Indian actors lead the list.
7. In Egyptian titles, **Hassan Hosny** and **Ahmed Helmy** appear the most (13 titles each).
8. The average movie is about **100 minutes**, and 1,142 movies are longer than 2 hours.
9. **Genre trends:** International Movies and Dramas grew the fastest and peaked in 2018–2019. Documentaries were added less after 2019.

---

## 6. Data Ethics
- The dataset is public on Kaggle and holds no private or sensitive personal data: no users, no accounts and no viewing history.
- The only names are directors and actors, who are public figures listed in Netflix's public catalogue.
- The data source is cited above.

