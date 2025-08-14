#----------Exploratory Data Analysis----------------------


select * from  layoffs_staging2;


select Max(total_laid_off),Max(percentage_laid_off)
from layoffs_staging2;

select * from  layoffs_staging2
where percentage_laid_off = 1
order by funds_raised_millions desc;

select company,sum(total_laid_off) from  layoffs_staging2
group by company order by 2 desc;


select Min(`date`) ,Max(`date`) 
from layoffs_staging2;

select country,sum(total_laid_off) from  layoffs_staging2
group by country order by 2 desc;


select * from layoffs_staging2;

select year(`date`),sum(total_laid_off) from  layoffs_staging2
group by year(`date`) order by 1 desc;


select stage,sum(total_laid_off) from  layoffs_staging2
group by stage  order by 2 desc;

select company,avg(percentage_laid_off) from  layoffs_staging2
group by company order by 2 desc;


select substring(`date`,1,7) as MONTH , sum(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7)  is not null
group by  MONTH
order by 1 asc ;


with Rolling_Total AS(
select substring(`date`,1,7) as MONTH , sum(total_laid_off) AS total_off
from layoffs_staging2
where substring(`date`,1,7)  is not null
group by  MONTH
order by 1 asc )
select MONTH,total_off,
sum(total_off) over(order by MONTH) AS Rolling_Total
from Rolling_Total;

select company,sum(total_laid_off) from  layoffs_staging2
group by company order by 2 desc;

select company,year(`date`),sum(total_laid_off) 
from  layoffs_staging2
group by company,year(`date`)
order by 3 desc;


with company_year (company,years,total_laid_off) AS
(
select company,year(`date`),sum(total_laid_off) 
from  layoffs_staging2
group by company,year(`date`)
),company_year_rank AS
(select * ,dense_rank() over(partition by years order by total_laid_off desc) AS Ranking
from  company_year
where years is not null
)
select * from company_year_rank
where Ranking <=5;































