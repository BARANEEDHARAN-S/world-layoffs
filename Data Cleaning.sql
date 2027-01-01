SELECT * FROM world_layoffs.layoffs;

-- STEP 1: Remove Duplicate
-- STEP 2: Standardize the Data
-- STEP 3: Null Values
-- STEP 4: Remove the Un-neccessary Cloumns.

# CREATING A "STAGING TABLE" & "INSERTING ORIGINAL TABLE DATA INTO IT"

CREATE TABLE layoffs_staging
LIKE layoffs;
SELECT * FROM layoffs_staging;

INSERT layoffs_staging
SELECT *
FROM layoffs;

# 1. REMOVE DULPLICATES

SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,Stage,country,funds_raised_millions) AS row_no
 FROM layoffs_staging;
 
 WITH duplicate_cte AS
 (
 SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,Stage,country,funds_raised_millions) AS row_no
 FROM layoffs_staging
 )
 SELECT *
 FROM duplicate_cte
 WHERE row_no > 1 ;
 
 SELECT * FROM layoffs_staging
 WHERE company = 'Yahoo';
 
 
 WITH duplicate_cte AS
 (
 SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,Stage,country,funds_raised_millions) AS row_no
 FROM layoffs_staging
 )
 DELETE
 FROM duplicate_cte
 WHERE row_no > 1 ;
 
 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` text,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` text,
  `row_no` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
SELECT * FROM layoffs_staging2;

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,Stage,country,funds_raised_millions) AS row_no
 FROM layoffs_staging;

 SELECT *
 FROM layoffs_staging2
 WHERE row_no > 1;
 SELECT * FROM layoffs_staging2;
 
 # 2. Standardizing the DATA
 
SELECT company, trim(company)
FROM layoffs_staging2;

Update layoffs_staging2
set company = trim(company);

SELECT *
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';

UPDATE Layoffs_staging2
SET industry = 'Crypto'
where industry LIKE 'Crypto%';

SELECT distinct country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2;


update Layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
where country LIKE 'United States%';

SELECT distinct `date`
FROM layoffs_staging2;

# 4. Chage date formate from text to date & UPDATE IT.

SELECT 	`date`,
STR_TO_DATE(`date`, '%m/%d/%Y')
FROM layoffs_staging2;

update Layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');
SELECT * FROM layoffs_staging2;

ALTER TABLE layoffs_staging2
MODIFY column `date` DATE;

# 5. Checking for NULL and Filling it Possible

SELECT * FROM layoffs_staging2
WHERE industry IS NULL 
OR industry = '';

SELECT * FROM layoffs_staging2
WHERE company = 'Carvana';

SELECT  t1.industry,t2.industry 
FROM layoffs_staging2 as t1
JOIN layoffs_staging2 as t2
    ON t1.company = t2.company
    AND t1.location = t2.location
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL ;

UPDATE layoffs_staging2 as t1
JOIN layoffs_staging2 as T2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL; 

Select * from layoffs_staging2
where total_laid_off is null
and  percentage_laid_off is null;  

delete from layoffs_staging2
where total_laid_off is null
and  percentage_laid_off is null; 

alter table layoffs_staging2
drop column row_no;

select * from layoffs_staging2;