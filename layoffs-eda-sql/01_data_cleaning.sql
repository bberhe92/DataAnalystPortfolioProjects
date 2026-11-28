-- ============================================================
-- Layoffs dataset: exploratory data analysis (MySQL)
-- Table used: layoffs_staging2 (cleaned in 01_data_cleaning.sql)
-- Note: 654 of 4,107 rows have no layoff figures (NULL).
-- SUM() and MAX() ignore NULLs, so totals are unaffected.
-- ============================================================
-- ------------------------------------------------------------
-- 1. Orientation
-- ------------------------------------------------------------
SELECT
  COUNT(*) AS total_rows
FROM layoffs_staging2;
SELECT
  MIN(`date`) AS first_date,
  MAX(`date`) AS last_date
FROM layoffs_staging2;
-- ------------------------------------------------------------
-- 2. Size of layoffs
-- ------------------------------------------------------------
-- Largest single layoff event
SELECT
  company,
  total_laid_off,
  `date`
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
ORDER BY total_laid_off DESC
LIMIT 5;
-- Highest and lowest percentage of a workforce laid off
SELECT
  MAX(percentage_laid_off) AS max_pct,
  MIN(percentage_laid_off) AS min_pct
FROM layoffs_staging2
WHERE percentage_laid_off IS NOT NULL;
-- Companies that laid off 100% of staff (went out of business?)
SELECT
  company,
  industry,
  stage,
  total_laid_off,
  funds_raised
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised DESC;
-- ------------------------------------------------------------
-- 3. Totals by group
-- ------------------------------------------------------------
-- Top 10 companies by total layoffs across the whole dataset
SELECT
  company,
  SUM(total_laid_off) AS total_off
FROM layoffs_staging2
GROUP BY company
ORDER BY total_off DESC
LIMIT 10;
-- By industry
SELECT
  industry,
  SUM(total_laid_off) AS total_off
FROM layoffs_staging2
GROUP BY industry
ORDER BY total_off DESC;
-- By country
SELECT
  country,
  SUM(total_laid_off) AS total_off
FROM layoffs_staging2
GROUP BY country
ORDER BY total_off DESC;
-- By company funding stage
SELECT
  stage,
  SUM(total_laid_off) AS total_off
FROM layoffs_staging2
GROUP BY stage
ORDER BY total_off DESC;
-- By year
SELECT
  YEAR(`date`) AS yr,
  SUM(total_laid_off) AS total_off
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY yr;
-- ------------------------------------------------------------
-- 4. Over time
-- ------------------------------------------------------------
-- Rolling total of layoffs by month
WITH monthly AS (
  SELECT
    SUBSTRING(`date`, 1, 7) AS `month`,
    SUM(total_laid_off) AS total_off
  FROM layoffs_staging2
  WHERE `date` IS NOT NULL
  GROUP BY `month`
)
SELECT
  `month`,
  total_off,
  SUM(total_off) OVER (ORDER BY `month`) AS rolling_total
FROM monthly
ORDER BY `month`;
-- Top 5 companies by layoffs, per year
WITH company_year(company, yr, total_off) AS (
  SELECT
    company,
    YEAR(`date`),
    SUM(total_laid_off)
  FROM layoffs_staging2
  GROUP BY company,
    YEAR(`date`)
),
  ranked AS (
  SELECT
    *,
    DENSE_RANK() OVER (PARTITION BY yr ORDER BY total_off DESC) AS ranking
  FROM company_year
  WHERE yr IS NOT NULL
    AND total_off IS NOT NULL
)
SELECT
  *
FROM ranked
WHERE ranking <= 5
ORDER BY yr,
  ranking;
-- ------------------------------------------------------------
-- 5. MY OWN QUESTIONS (write these queries yourself)
-- Add the query under each question and note the answer in a comment.
-- ------------------------------------------------------------
-- Q1: What share of companies in the data laid off 100% of staff?
SELECT
  COUNT(DISTINCT company) AS companies_laid_off_all_staff
FROM layoffs_staging2
WHERE percentage_laid_off = 1;
SELECT
  COUNT(DISTINCT company) AS all_companies
FROM layoffs_staging2;
SELECT
  ROUND((
    SELECT
      COUNT(DISTINCT company)
    FROM layoffs_staging2
    WHERE percentage_laid_off = 1
  ) / COUNT(DISTINCT company) * 100, 1) AS pct_laid_off_all_companies
FROM layoffs_staging2;
-- Answer: 11.3% of companies (292 of 2,588) laid off all staff.
-- Q2: Which industry had the most layoffs in each year?
WITH industry_year(industry, yr, total_off) AS (
  SELECT
    industry,
    YEAR(`date`),
    SUM(total_laid_off)
  FROM layoffs_staging2
  GROUP BY industry,
    YEAR(`date`)
),
  ranked AS (
  SELECT
    *,
    DENSE_RANK() OVER (PARTITION BY yr ORDER BY total_off DESC) AS ranking
  FROM industry_year
  WHERE yr IS NOT NULL
    AND total_off IS NOT NULL
)
SELECT
  *
FROM ranked
WHERE ranking = 1
ORDER BY yr;
-- Answer (top industry by layoffs each year): 
-- 2020 Transportation 14,628;
-- 2021 Consumer 3,600; 
-- 2022 Retail 20,447; 
-- 2023 Other 35,844;
-- 2024 Transportation 18,858; 
-- 2025 Hardware 30,090; 
-- 2026 Retail 21,615
-- Note: data covers 2020-03-11 to 2026-11-06, so 2020 and 2026 are partial years.
SELECT
  MIN(`date`) AS first_date,
  MAX(`date`) AS last_date
FROM layoffs_staging2;
-- Q3: Do heavily funded companies lay off a bigger or smaller share of
--     their workforce than lightly funded ones?
SELECT
  CASE WHEN funds_raised < 100 THEN '1_low' WHEN funds_raised < 1000 THEN '2_medium' ELSE '3_high' END AS funding_band,
  COUNT(*) AS rows_in_band,
  ROUND(AVG(percentage_laid_off), 3) AS avg_pct_laid_off
FROM layoffs_staging2
WHERE funds_raised IS NOT NULL
  AND percentage_laid_off IS NOT NULL
GROUP BY funding_band
ORDER BY funding_band;
SELECT
  CASE WHEN funds_raised < 100 THEN '1_low' WHEN funds_raised < 1000 THEN '2_medium' ELSE '3_high' END AS funding_band,
  COUNT(*) AS rows_in_band,
  ROUND(AVG(percentage_laid_off), 3) AS avg_pct_laid_off
FROM layoffs_staging2
WHERE funds_raised IS NOT NULL
  AND percentage_laid_off IS NOT NULL
  AND percentage_laid_off < 1
GROUP BY funding_band
ORDER BY funding_band;
-- Answer (excluding 100% layoffs): average share laid off still falls as funding rises:
-- low 24.5% (692 rows), medium 17.2% (1,316), high 13.8% (284).
-- Including 100% layoffs the averages were 43.1% / 20.8% / 16.5%: 226 of the 294
-- rows with a 100% layoff are in the low-funding band, which inflates that band.
-- Caveats: rows are layoff events, not unique companies; the bands are my own cut-offs;
-- this shows an association, not that funding causes smaller layoffs.
