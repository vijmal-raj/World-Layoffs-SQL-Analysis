-- DATA CLEANING

SELECT * 
FROM layoffs;

CREATE TABLE layoffs_staging
LIKE layoffs;

SELECT * 
FROM layoffs_staging;
INSERT layoffs_staging
SELECT * 
FROM layoffs;

SELECT * 
FROM layoffs_staging;

SELECT * , 
ROW_NUMBER() OVER(partition by company , location, industry , total_laid_off, percentage_laid_off , `date` , stage , country ,funds_raised_millions ) as RANKS
FROM layoffs_staging;

WITH  duplicate_cte AS
(
SELECT * , 
ROW_NUMBER() OVER(partition by company , location, industry , total_laid_off, percentage_laid_off , `date` , stage , country ,funds_raised_millions ) as RANKS
FROM layoffs_staging
)
SELECT * FROM duplicate_cte WHERE RANKS>1;



WITH  duplicate_cte AS
(
SELECT * , 
ROW_NUMBER() OVER(partition by company , location, industry , total_laid_off, percentage_laid_off , `date` , stage , country ,funds_raised_millions ) as RANKS
FROM layoffs_staging
)
SELECT * FROM duplicate_cte WHERE RANKS>1;

CREATE TABLE `layoffs_staging1` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `reo_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * 
FROM layoffs_staging1;

INSERT layoffs_staging1
SELECT * , 
ROW_NUMBER() OVER(partition by company , location, industry , total_laid_off, percentage_laid_off , `date` , stage , country ,funds_raised_millions ) as RANKS
FROM layoffs_staging;

SELECT * 
FROM layoffs_staging1
WHERE reo_num >1;

SET SQL_SAFE_UPDATES = 0;

DELETE
FROM layoffs_staging1
WHERE reo_num >1;

SELECT * 
FROM layoffs_staging1;

-- STANDARDIZING

SELECT company  , TRIM(company)
FROM layoffs_staging1;

UPDATE layoffs_staging1
SET company = TRIM(company);



SELECT DISTINCT industry FROM layoffs_staging1
ORDER BY 1;

SELECT *  
FROM layoffs_staging1 
WHERE industry LIKE 'crypto%';

UPDATE layoffs_staging1
SET industry = 'crypto'
WHERE industry LIKE 'crypto%';

SELECT DISTINCT country
FROM layoffs_staging1
order by 1;


UPDATE layoffs_staging1 
SET country = 'United States' 
WHERE country like 'United States%';

SELECT `date` FROM layoffs_staging1;

SELECT `date`,
str_to_date(`date` , '%m/%d/%Y')
FROM layoffs_staging1;

UPDATE layoffs_staging1
SET `date` = str_to_date(`date` , '%m/%d/%Y');

ALTER TABLE layoffs_staging1
MODIFY COLUMN `date` DATE;

SELECT * FROM layoffs_staging1;

SELECT *
FROM layoffs_staging1
WHERE total_laid_off is NULL 
and percentage_laid_off is NULL;


SELECT * FROM layoffs_staging1;



SELECT * 
FROM layoffs_staging1
WHERE industry is null
or industry = '';

SELECT * 
FROM layoffs_staging1
WHERE company = 'Airbnb';

UPDATE layoffs_staging1
SET industry = null
WHERE industry = '';


SELECT t1.industry , t2.industry
FROM layoffs_staging1 as t1
JOIN layoffs_staging1 as t2
ON 
	t1.company = t2.company
    AND t1.location = t2.location
WHERE 
	(t1.industry is NULL or t1.industry = '')
    AND t2.industry is not null;

UPDATE layoffs_staging1 as t1
JOIN layoffs_staging1 as t2
ON 
	t1.company = t2.company
SET t1.industry = t2.industry
WHERE 
	t1.industry is NULL
    AND t2.industry is not null;










ALTER TABLE layoffs_staging1
DROP COLUMN reo_num;

SELECT * FROM layoffs_staging1;





