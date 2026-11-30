# Layoffs Analysis: Data Cleaning and Exploratory Analysis in MySQL

**Tool used:** MySQL (MySQL Workbench)
**Skills shown:** data cleaning, window functions (`ROW_NUMBER`, `DENSE_RANK`), CTEs, aggregation, data type conversion, exploratory analysis

> **Credit:** This started as a guided project following Alex the Analyst's MySQL series ([source](https://github.com/AlexTheAnalyst/MySQL-YouTube-Series)). The cleaning decisions for my version of the data, the data type fixes, the write-up and the three extension questions in Section 4 are my own work.

## 1. Question and data

**Question:** How did tech and startup layoffs change over time, and which industries, countries and kinds of company were hit hardest?

**Data:** [Layoffs 2022 dataset on Kaggle](https://www.kaggle.com/datasets/swaptr/layoffs-2022). My copy has 4,110 rows, covering **11 March 2020 to 6 November 2026**, so 2020 and 2026 are partial years. Key columns: company, location, industry, stage, country, date, total laid off, percentage laid off, funds raised (`funds_raised` is the amount raised by the company, in millions of US dollars).

## 2. Data cleaning (`01_data_cleaning.sql`)

I worked on a staging copy and left the raw table untouched.

| Step | What I did | Result |
|---|---|---|
| Duplicates | Flagged repeats with `ROW_NUMBER()` over all key columns, checked them, then deleted | 3 duplicates removed (4,110 to 4,107 rows) |
| Text | Trimmed stray spaces in company names | 12 names fixed |
| Dates | Converted text dates (`10/14/2022`) to a real `DATE` type | All 4,107 converted |
| Numbers | Turned blank strings into `NULL`, then converted layoff columns from text to `INT` / `DECIMAL(6,4)` | 1,393 blank totals and 1,521 blank percentages became `NULL` |
| Industry | Set one blank industry (Appsmith) to `Other` | 1 row |
| Missing figures | **Kept** the 654 rows with no layoff total or percentage | See decision below |

![Duplicates found before deleting](images/01-duplicates-found.png)

![Final column types](images/04-data-types.png)

**Why I kept the 654 rows with no layoff figures (about 16%):** `SUM()` and `MAX()` ignore `NULL`s, so they do not change any totals, and the rows still count towards company and industry numbers. Where a query needs real figures I filter them out. The cost is that every total below is a **minimum**, because those layoffs have no recorded size.

## 3. Findings: size, industries and time (`02_exploratory_analysis.sql`)

- The largest single layoff event in the data was **22,000** people, and the highest share of a workforce laid off was **100%**.
- Largest total layoffs by company: **Amazon (59,810), Intel (43,167), Meta (35,700), Microsoft (35,355), Cisco (18,521)**.
- By industry, **Retail (106,921)** and **Consumer (92,338)** had the most layoffs, followed by **Other (86,393)**, Transportation (68,363), Hardware (58,915) and Finance (58,449). Because "Other" is a catch-all label, the clearest sector results are Retail and Consumer.
- By country, the **United States** accounts for **568,985** layoffs, about 72% of the 787,222 recorded in total, far ahead of India (59,216), Germany (30,904), the United Kingdom (20,429) and Sweden (19,929). This reflects what the dataset covers as well as real activity.
- By year, layoffs peaked in **2023 at 214,065**, about 42% above 2022 (150,541). They then fell to 128,592 in 2024 and 107,593 in 2025, roughly half the 2023 peak. 2021 was the quietest year (15,810), and 2020 (70,735) and 2026 (99,886) are partial years.

## 4. My own questions

### Q1. What share of companies laid off 100% of their staff?

**292 of 2,588 companies (11.3%)** reported laying off all staff, roughly 1 in 9. A 100% layoff does not prove a company shut down, so I describe it as "laid off all staff".

### Q2. Which industry had the most layoffs each year?

![Top industry per year](images/10-q2-top-industry.png)

| Year | Top industry | Total laid off |
|---|---|---|
| 2020 (partial) | Transportation | 14,628 |
| 2021 | Consumer | 3,600 |
| 2022 | Retail | 20,447 |
| 2023 | Other | 35,844 |
| 2024 | Transportation | 18,858 |
| 2025 | Hardware | 30,090 |
| 2026 (partial) | Retail | 21,615 |

"Other" is a catch-all label, not a real industry, so the 2023 result should be read with care. Totals only include rows that have a layoff figure.

### Q3. Do heavily funded companies lay off a smaller share of staff?

I grouped layoff events into funding bands (low: under $100 million raised, medium: $100 million to under $1 billion, high: $1 billion and over) and compared the average share of staff laid off.

![Average share laid off by funding band, excluding 100% layoffs](images/12-q3-excluding-100pct.png)

| Funding band | Rows | Average share laid off (excl. 100% layoffs) | Including 100% layoffs |
|---|---|---|---|
| Low | 692 | 24.5% | 43.1% |
| Medium | 1,316 | 17.2% | 20.8% |
| High | 284 | 13.8% | 16.5% |

The average share falls as funding rises, and the pattern holds after removing the 100% layoffs. Of the 294 rows with a 100% layoff, 226 are in the low-funding band, which is why that band's average drops so far when they are excluded.

## 5. Limitations

- 654 rows (16%) have no layoff figures, so all totals are minimums.
- 2020 and 2026 are partial years and should not be compared directly with 2021 to 2025.
- Rows are layoff events, not unique companies, so a company with several rounds appears several times.
- The funding bands are my own cut-offs. Q3 shows an association, not that funding causes smaller layoffs.
- "Other" is a broad industry category that can top a year without describing a real sector.

## 6. Files

- `01_data_cleaning.sql`: staging table, duplicates, standardising, type fixes, NULL handling
- `02_exploratory_analysis.sql`: orientation, totals by group, time trends and my three extension questions
- `images/`: screenshots of key results
