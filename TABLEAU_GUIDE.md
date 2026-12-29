# Tableau – Netflix Dashboard

**File:** `tableau/Netflix_Dashboard.twbx` (the data is inside, so it opens on any computer)

**Data sources:** the notebook saves one CSV for each SQL table, with exactly the same columns:
- `outputs/netflix_clean.csv`
- `outputs/genres.csv`
- `outputs/people.csv`

| Data source in Tableau | Built from | Used on |
|---|---|---|
| netflix | `netflix_clean.csv` | Home, Growth, Countries, Audience |
| genres + netflix | `genres.csv` **inner join** `netflix_clean.csv` on `show_id` | Genres |
| people + netflix | `people.csv` **inner join** `netflix_clean.csv` on `show_id` | People |

The joins work like the SQL `JOIN ... ON genres.show_id = netflix.show_id`. They give the Genres and People pages the `type` and `year_added` columns, so the same filters work there too. To see a join in Tableau, open the **Data Source** tab.

## Layout (same on every page)
- **Left sidebar:** the NETFLIX logo plus 6 navigation buttons (⌂ Home, ▲ Growth, ◉ Countries, ♫ Genres, ☺ People, ★ Audience). The current page's button is red. Each button is a **Navigation button** object (Dashboard → Objects → Navigation).
- **Top bar:** the page title and a short description.
- **Filters:** **Type** and **Year Added** dropdowns on every page. They are set to "All Using This Data Source", so a choice on one page also applies to the other pages that use the same data source.
- **Click to filter:** clicking a mark in any chart filters the other charts on the same page (Dashboard → Actions → Filter, "On Select").

## Pages
| Page | What it shows | Sheets |
|---|---|---|
| **⌂ Home** (overview) | KPIs, growth trend, Movies vs TV split, recent activity | KPI Titles, KPI Movies, KPI TV Shows, KPI Countries, Titles per Year (line), Movies vs TV (pie), Recently Added (table) |
| **▲ Growth** | How fast Netflix added titles | KPI Movies, KPI TV Shows, Growth by Type (line), Titles by Month (bar), Release Year (bar) |
| **◉ Countries** | Where content comes from | World Map (filled map), Top 10 Countries (bar) |
| **♫ Genres** | The most common genres | Top 10 Genres (bar), Genres by Type (stacked bar), Genre Trends (line, top 5 genres per year) |
| **☺ People** | The top directors and actors | Top Directors (bar), Top Actors (bar) |
| **★ Audience** | Who the content is for and how long movies are | Audience Groups (bar), Audience by Type (stacked bar), Movie Length (bar) |

## Calculated fields
| Name | Formula |
|---|---|
| Titles | `COUNTD([show_id])` |
| Movies | `COUNTD(IF [type] = "Movie" THEN [show_id] END)` |
| TV Shows | `COUNTD(IF [type] = "TV Show" THEN [show_id] END)` |
| Countries | `COUNTD(IF [country] <> "Unknown" THEN [country] END)` |
| Size Group | `IF COUNTD([show_id]) > 1000 THEN "More than 1000" ELSEIF COUNTD([show_id]) > 200 THEN "200 - 1000" ELSE "Less than 200" END` (colors the map and the country bars) |
| Movie Length | `IF [type] = "Movie" THEN IF [duration] < 60 THEN "Short" ELSEIF [duration] <= 120 THEN "Normal" ELSE "Long" END END` |

## How the professor's requirements are covered
| Requirement | In this workbook |
|---|---|
| Home dashboard as the main page | ⌂ Home page: KPIs, charts and "Recently Added" |
| Sidebar navigation with icons and labels | Left sidebar, 6 buttons with icons |
| Top bar with logo and page title | NETFLIX logo plus a dark title bar |
| A separate dashboard per menu item | 6 pages, each with its own charts |
| Global filters | Type and Year Added on every page |
| Interactive filtering / drill-down | Click any chart to filter the page; the map has tooltips |
| Export | Tableau's built-in **File → Print to PDF**, **Worksheet → Export → Data / Crosstab to Excel**, and **Dashboard → Export Image** |
| Consistent design | The same sidebar, top bar, filters and colors on every page |

To keep the project simple, we did not add notifications, a user profile, chart-type switching or a collapsible sidebar. They don't fit a static Netflix dataset.

## Key insights shown
- 8,790 titles: 6,126 movies and 2,664 TV shows, from 85 countries.
- The peak year was 2019, with 2,016 titles added.
- The United States, India and the United Kingdom have the most titles.
- International Movies, Dramas and Comedies are the top genres; International Movies and Dramas peaked in 2018–2019.
- Rajiv Chilaka is the top director (22 titles), and Anupam Kher is the top actor (43 titles).
- Adults is the largest audience (4,007 titles).
