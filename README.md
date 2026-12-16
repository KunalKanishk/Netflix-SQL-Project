# Netflix Movies & TV Shows Analysis using SQL

An exploratory data analysis (EDA) of Netflix's content catalogue using **MySQL**. The project answers 10 business questions about content type, ratings, countries, genres, directors, durations and release years.

## Project Overview

| Item | Details |
|---|---|
| **Objective** | Understand Netflix's content mix and trends using SQL |
| **Dataset** | Netflix Movies and TV Shows dataset (8,807 records, 12 columns) |
| **Tools** | MySQL, MySQL Workbench |
| **Category** | Exploratory Data Analysis (EDA) |

## Dataset Columns

`show_id`, `type`, `title`, `director`, `cast`, `country`, `date_added`, `release_year`, `rating`, `duration`, `listed_in`, `description`

## Business Questions Answered

| # | Question | Key SQL Technique |
|---|---|---|
| 1 | How many Movies vs TV Shows are there? | `GROUP BY`, `COUNT` |
| 2 | What is the most common rating for each content type? | CTE, `RANK()` window function |
| 3 | Which movies were released in a given year (e.g. 2020)? | `WHERE` with multiple conditions |
| 4 | Which are the top 5 countries by content? | Recursive CTE to split comma-separated values |
| 5 | What is the longest movie? | `REGEXP`, `CAST`, `SUBSTRING_INDEX` |
| 6 | How can content be categorised as Good or Bad based on keywords in the description? | `CASE WHEN`, `LIKE` |
| 7 | Which titles were directed by Rajiv Chilaka? | Recursive CTE for multiple directors |
| 8 | Which TV shows have more than 5 seasons? | String functions, `CAST` |
| 9 | How many titles are in each genre? | Recursive CTE |
| 10 | Which 5 years have the highest share of Indian content? | Subquery, `ROUND`, percentage calculation |

## Key Findings

### Top 5 countries by content

| Country | Total Content |
|---|---:|
| United States | 3,677 |
| India | 1,046 |
| United Kingdom | 805 |
| Canada | 445 |
| France | 392 |

> A title produced by several countries is counted once for each country, so these totals add up to more than the number of titles.

### Other results

| Question | Result |
|---|---|
| Movies vs TV Shows | [add Movies count and TV Shows count] |
| Most common rating | [add rating for Movies and for TV Shows] |
| Longest movie | [add title and duration] |
| Titles by Rajiv Chilaka | [add number of titles] |
| TV shows with more than 5 seasons | [add count] |
| Most common genre | [add genre and count] |
| Top year for Indian content | [add year and percentage] |

### Business insights

- The United States is the largest contributor to the catalogue, and India is second.
- Country and genre data is stored as comma-separated text, so it must be split before counting. Without this, individual countries and genres are undercounted.
- Ratings show the maturity profile of the library.
- Keyword-based classification of descriptions shows how basic text analysis can be done in SQL.

## SQL Concepts Used

- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT`
- Aggregate functions: `COUNT()`, `ROUND()`
- Common Table Expressions (CTEs) and **recursive CTEs**
- Window functions: `RANK() OVER (PARTITION BY ... ORDER BY ...)`
- `CASE WHEN` for conditional classification
- String functions: `SUBSTRING_INDEX()`, `SUBSTRING()`, `LOCATE()`, `TRIM()`, `LOWER()`
- Pattern matching: `LIKE`, `REGEXP`
- Type conversion: `CAST()`
- Subqueries

## Repository Structure

```
.
├── Netflix.sql     # All 10 queries
└── README.md       # Project documentation
```

## How to Run

1. Download the Netflix Movies and TV Shows dataset (CSV) and import it into MySQL as a table (the queries use `netflix_titles_staging`).
2. Run `use netflix;` to select the database.
3. Open `Netflix.sql` in MySQL Workbench and run the queries one by one.

## Data Preparation Notes

- Work was done on a staging copy of the table so the raw data stays untouched.
- Multi-value columns (`country`, `director`, `listed_in`) were split using recursive CTEs.
- Duration values are text (for example `90 min` or `3 Seasons`), so they were validated with `REGEXP` and converted with `CAST` before comparing.

## What I Learned

- Writing recursive CTEs to split comma-separated values
- Using window functions to rank within groups
- Cleaning and preparing text data before analysis
- Turning query results into clear, business-readable insights

## Possible Next Steps

- Build a Power BI dashboard for these results
- Analyse how the catalogue changed by year added
- Use a proper bridge table for countries, genres and directors instead of splitting text at query time

## Author

**Kanishk**
B.Com (Programme), University of Delhi
Email: kanishk041226@gmail.com
LinkedIn: [add your LinkedIn URL]
