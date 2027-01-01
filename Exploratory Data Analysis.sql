SELECT * FROM world_layoffs.layoffs_staging2;

SELECT company,max(total_laid_off),max(percentage_laid_off)
FROM layoffs_staging2
group by company
order by 3;
 
SELECT distinct industry,max(total_laid_off),max(percentage_laid_off)
FROM layoffs_staging2
group by industry
order by 3;

SELECT distinct Country,sum(total_laid_off),sum(percentage_laid_off)
FROM layoffs_staging2
group by Country
order by 2;

select distinct industry,country, `date`
from layoffs_staging2
group by `date`,industry,country;


SELECT distinct industry,max(total_laid_off)
FROM layoffs_staging2
group by industry
order by 2;

SELECT  company ,sum(total_laid_off)
FROM layoffs_staging2
group by company
order by 2 desc;

SELECT  industry,sum(total_laid_off)
FROM layoffs_staging2
group by industry
order by 2 desc;

SELECT substring(`date`,1,7) ,sum(total_laid_off)
FROM layoffs_staging2
group by substring(`date`,1,7)
order by 2 desc;

SELECT substring(`date`,1,7) ,sum(total_laid_off)
FROM layoffs_staging2
group by substring(`date`,1,7)
order by 1 desc;

with rolling_total as(
SELECT substring(`date`,1,7) as `date` ,sum(total_laid_off) as total_laid_off
FROM layoffs_staging2
where `date` is not null
group by substring(`date`,1,7)
order by 1 desc)
select `date`,total_laid_off,sum(total_laid_off) over(order by `date`) as rolling_total
from rolling_total;

select company,year(`date`),sum(total_laid_off)
from layoffs_staging2
group by company,year(`date`)
order by 3 desc;

with company_year as
(
select company,year(`date`) as years,sum(total_laid_off) as total_laid_off
from layoffs_staging2
group by company,year(`date`)
), company_year_rank as
(
select *,
dense_rank() over(partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null
)
select * from company_year_rank
where ranking <=5;
