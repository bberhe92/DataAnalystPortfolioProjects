-- ============================================================
-- Layoffs dataset: data cleaning (MySQL)
-- Steps: 1) staging copy  2) remove duplicates  3) standardise
--        4) fix data types  5) handle NULL / blank values
-- Raw table is left untouched; all work happens on copies.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Staging copy (never edit the raw table)
-- ------------------------------------------------------------
CREATE TABLE layoffs_staging LIKE layoffs;

INSERT INTO layoffs_staging
SELECT * FROM layoffs;

-- ------------------------------------------------------------
-- 2. Remove duplicates
-- MySQL cannot DELETE from a CTE, so build a second staging
-- table that carries a row_num column, then delete from that.
-- ------------------------------------------------------------
CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `total_laid_off` text,
  `date` text,
  `percentage_laid_off` text,
  `industry` text,
  `source` text,
  `stage` text,
  `funds_raised` int DEFAULT NULL,
  `country` text,
  `date_added` text,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER (
  PARTITION BY company, location, total_laid_off, `date`,
               percentage_laid_off, industry, stage, country
) AS row_num
FROM layoffs_staging;

-- Check first: these are the rows that will be deleted
SELECT *
FROM layoffs_staging2
WHERE row_num > 1;

SET SQL_SAFE_UPDATES = 0;   -- needed for the delete below

DELETE FROM layoffs_staging2
WHERE row_num > 1;

-- ------------------------------------------------------------
-- 3. Standardise the data
-- ------------------------------------------------------------
-- 3a. Trim stray spaces in company names
UPDATE layoffs_staging2
SET company = TRIM(company);

-- 3b. Check categories for near-duplicates (e.g. "Crypto" vs "Crypto Currency")
SELECT DISTINCT industry FROM layoffs_staging2 ORDER BY 1;
SELECT DISTINCT country  FROM layoffs_staging2 ORDER BY 1;

-- 3c. Trailing full stops in country (e.g. "United States.")
--     Only run the UPDATE if the SELECT below shows a difference.
SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY 1;

-- UPDATE layoffs_staging2
-- SET country = TRIM(TRAILING '.' FROM country)
-- WHERE country LIKE '%.';

-- ------------------------------------------------------------
-- 4. Fix data types
-- ------------------------------------------------------------
-- 4a. Date: text -> DATE
--     Check the stored format first; adjust the format string if needed.
SELECT `date` FROM layoffs_staging2 LIMIT 10;

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

-- 4b. Numbers stored as text -> numeric.
--     On text columns MAX() and ORDER BY compare alphabetically
--     ('9' sorts above '10000'), which gives wrong EDA results.
--     Blank or 'NULL' strings must become real NULLs first.
UPDATE layoffs_staging2
SET total_laid_off = NULL
WHERE total_laid_off = '' OR total_laid_off = 'NULL';

UPDATE layoffs_staging2
SET percentage_laid_off = NULL
WHERE percentage_laid_off = '' OR percentage_laid_off = 'NULL';

ALTER TABLE layoffs_staging2
MODIFY COLUMN total_laid_off INT,
MODIFY COLUMN percentage_laid_off DECIMAL(6,4);

-- ------------------------------------------------------------
-- 5. NULL and blank values
-- ------------------------------------------------------------
-- 5a. Blank industry -> NULL, then review
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL;

-- Fix by hand where the right value is known (e.g. from another row
-- for the same company, or a quick lookup):
UPDATE layoffs_staging2
SET industry = 'Other'
WHERE company = 'Appsmith';

-- 5b. Rows with NO layoff figures at all
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

-- DECISION I kept. 654 of 4,107 rows have no layoff figures. 
-- NULLs are ignored by SUM/MAX, so they do not change totals; excluded with a filter where counts matter.
-- DELETE FROM layoffs_staging2
-- WHERE total_laid_off IS NULL
--   AND percentage_laid_off IS NULL;

-- ------------------------------------------------------------
-- 6. Remove the helper column and restore safe updates
-- ------------------------------------------------------------
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM layoffs_staging2;
