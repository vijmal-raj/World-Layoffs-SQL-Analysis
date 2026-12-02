SELECT *
FROM layoffs_staging1;

SELECT COUNT(*) AS total_records
FROM layoffs_staging1;

SELECT MAX(total_laid_off),
       MAX(CAST(percentage_laid_off AS DECIMAL(10,4)))
FROM layoffs_staging1;

SELECT MIN(`date`) AS start_date,
       MAX(`date`) AS end_date
FROM layoffs_staging1;

SELECT SUM(total_laid_off) AS worldwide_layoffs
FROM layoffs_staging1;

SELECT *
FROM layoffs_staging1
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;

SELECT *
FROM layoffs_staging1
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

SELECT company,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging1
GROUP BY company
ORDER BY total_layoffs DESC;

SELECT company,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging1
GROUP BY company
ORDER BY total_layoffs DESC
LIMIT 10;

SELECT industry,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging1
GROUP BY industry
ORDER BY total_layoffs DESC;

SELECT industry,
       COUNT(DISTINCT company) AS affected_companies
FROM layoffs_staging1
GROUP BY industry
ORDER BY affected_companies DESC;

SELECT industry,
       ROUND(AVG(total_laid_off), 2) AS average_layoffs
FROM layoffs_staging1
GROUP BY industry
ORDER BY average_layoffs DESC;

SELECT industry,
       SUM(total_laid_off) AS total_layoffs,
       ROUND(
           SUM(total_laid_off) * 100.0 /
           (SELECT SUM(total_laid_off)
            FROM layoffs_staging1), 2
       ) AS percentage_contribution
FROM layoffs_staging1
GROUP BY industry
ORDER BY percentage_contribution DESC;

SELECT country,
       location,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging1
GROUP BY country, location
ORDER BY total_layoffs DESC
LIMIT 10;

SELECT country,
       COUNT(DISTINCT company) AS affected_companies
FROM layoffs_staging1
GROUP BY country
ORDER BY affected_companies DESC;

SELECT stage,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging1
GROUP BY stage
ORDER BY total_layoffs DESC;

SELECT YEAR(`date`) AS layoff_year,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging1
WHERE `date` IS NOT NULL
GROUP BY YEAR(`date`)
ORDER BY layoff_year;

WITH rolling_total AS
(
    SELECT SUBSTRING(`date`, 1, 7) AS layoff_month,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging1
    WHERE `date` IS NOT NULL
    GROUP BY layoff_month
)

SELECT layoff_month,
       total_layoffs,
       SUM(total_layoffs) OVER(
           ORDER BY layoff_month
       ) AS rolling_total
FROM rolling_total;

WITH company_year AS
(
    SELECT company,
           YEAR(`date`) AS layoff_year,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging1
    WHERE `date` IS NOT NULL
    GROUP BY company, YEAR(`date`)
    HAVING SUM(total_laid_off) IS NOT NULL
),

company_year_rank AS
(
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY layoff_year
               ORDER BY total_layoffs DESC
           ) AS ranking
    FROM company_year
)

SELECT *
FROM company_year_rank
WHERE ranking <= 5
ORDER BY layoff_year, ranking;

WITH yearly_layoffs AS
(
    SELECT YEAR(`date`) AS layoff_year,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging1
    WHERE `date` IS NOT NULL
    GROUP BY YEAR(`date`)
),

previous_year AS
(
    SELECT *,
           LAG(total_layoffs) OVER(
               ORDER BY layoff_year
           ) AS previous_year_layoffs
    FROM yearly_layoffs
)

SELECT *,
       ROUND(
           (total_layoffs - previous_year_layoffs)
           * 100.0 / NULLIF(previous_year_layoffs, 0), 2
       ) AS yoy_growth_percentage
FROM previous_year;

WITH country_industry AS
(
    SELECT country,
           industry,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging1
    WHERE industry IS NOT NULL
    GROUP BY country, industry
    HAVING SUM(total_laid_off) IS NOT NULL
),

industry_rank AS
(
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY country
               ORDER BY total_layoffs DESC
           ) AS ranking
    FROM country_industry
)

SELECT *
FROM industry_rank
WHERE ranking <= 3
ORDER BY country, ranking;


