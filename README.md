# World Layoffs — MySQL Cleaning & Analysis

### End-to-end MySQL project cleaning global layoff records (world_layoffs.layoffs, March 2020 – early 2023) and analyzing layoff trends.

#### Files:

• **layoffs.csv** — Raw dataset (company, location, industry, total_laid_off, percentage_laid_off, date, stage, country, funds_raised_millions)
• **data_cleaning.sql** — Staging, duplicate checks, formatting, and null cleanup
• **eda.sql**— Group totals, peaks, monthly rolling totals, and yearly rankings

#### 1. Data Cleaning (data_cleaning.sql)

1. **Protect raw data:** Copy layoffs into staging tables (layoffs_staging and layoffs_staging2).
2. **Flag duplicates:** Number identical rows with ROW_NUMBER() across all 9 columns as row_no, load them into layoffs_staging2, and filter WHERE row_no > 1 (since MySQL cannot delete directly from duplicate_cte).
3. **Standardize text & dates:** Trim spaces on company, merge Crypto% values in industry into 'Crypto', strip trailing dots from 'United States%' in country, and convert date from text to DATE with STR_TO_DATE(date, '%m/%d/%Y').
4. **Fill missing industries:** Self-join layoffs_staging2 on company where industry IS NULL or '' and copy populated industry values (e.g., Carvana).
5. **Trim unused data:** Delete rows where both total_laid_off and percentage_laid_off are NULL, then drop row_no.

#### 2. Exploratory Analysis (eda.sql)

• **Peaks & totals:** Check MAX and SUM of total_laid_off and percentage_laid_off by company, industry, Country, and `date`.
• **Monthly rolling total:** Group by substring(date, 1, 7) inside the rolling_total CTE and run sum(total_laid_off) over(order by date).
• **Top 5 per year:** Sum layoffs by company and year(date) in company_year, rank each year with dense_rank() in company_year_rank, and keep WHERE ranking <= 5.

#### Skills Used:

MySQL Workbench · CTEs (WITH) · Window functions (ROW_NUMBER, DENSE_RANK, SUM OVER) · Self-joins · String & date functions (TRIM, SUBSTRING, STR_TO_DATE, YEAR)
