select *
from layoffs_staging3; 

select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging3; 

select *
from layoffs_staging3
where percentage_laid_off = 1 
order by total_laid_off desc;

select company, sum(total_laid_off)
from layoffs_staging3
group by company 
order by 2 desc;

select industry, sum(total_laid_off)
from layoffs_staging3
group by industry 
order by 2 desc;

select country, sum(total_laid_off)
from layoffs_staging3
group by country 
order by 2 desc;

select year(`date`), sum(total_laid_off)
from layoffs_staging3
where country = 'india'
group by year(`date`) 
order by 2 desc;

select company,industry, sum(total_laid_off)
from layoffs_staging3
where country = 'india'
group by company,industry 
order by 2 desc;

select substring(`date`,1,7) as `month`, sum(total_laid_off)
from layoffs_staging3
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc;

with rolling_total as 
(select substring(`date`,1,7) as `month`, sum(total_laid_off) as total_off
from layoffs_staging3
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc)
select `month`, total_off, sum(total_off) over(order by `month`) as rolling_total 
from rolling_total;

select sum(total_laid_off)
from layoffs_staging3;

select company,Year(`date`), sum(total_laid_off)
from layoffs_staging3
group by company,Year(`date`)
order by 3 desc;

with company_year (company,years, total_laid_off) as
(
select company,Year(`date`), sum(total_laid_off)
from layoffs_staging3
group by company,Year(`date`)
order by 3 desc), company_each_year as
(select * , dense_rank()over (partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null  
order by ranking)
select *
from company_each_year
where ranking <= 5
order by years ;