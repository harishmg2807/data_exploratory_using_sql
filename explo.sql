-- Data Cleaning
select * from layoffs;

-- step 1 :Remove duplicates
-- step 2 :Standardize the data
-- step 3:null values
-- step 4 : Remove columns

-- creating a another table same as our main table to just keep the raw data safe
create table layoffs_stagging
like layoffs;

select * from layoffs_stagging;

insert layoffs_stagging -- inserting all the recoreds from layoffs table to layoffs_stagging table
select * from layoffs;

select * from layoffs_stagging;

select *, 
row_number() over( partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_stagging;

with duplicate_cte as
(
select *, 
row_number() over( partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_stagging
)

select * from duplicate_cte  -- got our duplicate records in this table
where row_num > 1;

-- now we have to delete the duplicates
-- we cant delete in the cte so we are creating a new table with row num in it
CREATE TABLE `layoffs_stagging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * from layoffs_stagging2;

insert layoffs_stagging2 -- we are inserting all the values into the new table
select *, 
row_number() over( partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_stagging;

delete from layoffs_stagging2 -- now we are deleting the columns which are duplicates
where row_num > 1;

select * from layoffs_stagging2; -- now got the table which are non duplicates records in it

-- duplicates are removed


-- Standardizing the data
select company,(trim(company)) from layoffs_stagging2;

update layoffs_stagging2 -- trimmed the company records
set company = trim(company);

select distinct industry from layoffs_stagging2
order by 1;

select distinct industry from layoffs_stagging2
where industry like '%crypto%';

update layoffs_stagging2
set industry = 'Crypto'
where industry like '%Crypto%';

select distinct location from layoffs_stagging2
order by 1;

select distinct country from layoffs_stagging2
order by 1;

update layoffs_stagging2
set country = 'United States'
where country like '%United States%';

select * from layoffs_stagging2;

-- has to change the date column 

select `date`
 from layoffs_stagging2;
 
 update layoffs_stagging2
 set `date` = str_to_date ( `date`, '%m/%d/%Y');
 
 alter table layoffs_stagging2
 modify column `date` Date;
 
 select * from layoffs_stagging2;
 
 select * from layoffs_stagging2
 where total_laid_off is NULL;
 
 select * from layoffs_stagging2
 where industry is null ;
 
 select * from layoffs_stagging2
 where company = 'Airbnb';

update layoffs_stagging2
set industry = null
where industry = '';

update layoffs_stagging2 t1
join layoffs_stagging2 t2 on t1.company = t2.company 
set t1.industry = t2.industry
where (t1.industry is null) and t2.industry is not null;

 select * from layoffs_stagging2;
 
 select * from layoffs_stagging2
 where total_laid_off is Null and percentage_laid_off is null;
 
 -- will delete the values that is no use
 delete from layoffs_stagging2
 where total_laid_off is NULL and percentage_laid_off is nULL;
 
 alter table layoffs_stagging2
 drop column row_num;
 
  select * from layoffs_stagging2;

  
 -- Data cleaning is done -- Done Bro hurrayyyyyyy--
 
 
select total_laid_off from layoffs_stagging2;

select max(total_laid_off),max(percentage_laid_off) from layoffs_stagging2;

select * from layoffs_stagging2
where percentage_laid_off = 1
order by total_laid_off desc;

select company,sum(total_laid_off) from layoffs_stagging2
group by company 
order by 2 desc;

select * from layoffs_stagging2
order by 1;

select *, 
row_number() over( partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_stagging2;

CREATE TABLE `layoffs_stagging3` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert layoffs_stagging3
select *, 
row_number() over( partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs_stagging2;

select * from layoffs_stagging3;

delete from layoffs_stagging3
where row_num > 1;

alter table layoffs_stagging3
drop column row_num;

select company,sum(total_laid_off) from layoffs_stagging3
group by company 
order by 2 desc;

select max(`date`), min(`date`) from layoffs_stagging3;

select industry,sum(total_laid_off) from layoffs_stagging3
group by industry 
order by 2 desc;

select country,sum(percentage_laid_off) from layoffs_stagging3
group by country 
order by 2 desc;


select year(`date`),sum(total_laid_off) from layoffs_stagging3
group by year(`date`) 
order by 1 desc;

with company_year (company,years,total_laid_off) as
(
select company,year(`date`),sum(total_laid_off)
from layoffs_stagging3
group by company, year(`date`)
)

select *,
dense_rank() over(partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null;

select * from layoffs_stagging3;



