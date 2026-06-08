### SQL Retail Sales Analysis

Create Database Retail_sales;
use Retail_sales;

## Create a Table

CREATE TABLE retail_sales(
transactions_id INT NOT NULL,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(20),	
age	INT,
category VARCHAR(20),
quantiy INT,
price_per_unit INT,
cogs DECIMAL,
total_sale INT
);



 ## How many Row in this dataset avalivable
SELECT COUNT(*) FROM retail_sales;

## How many NULL value are avalible in this dataset
## Data Cleaning
SELECT * FROM retail_sales
WHERE 
     transactions_id IS NULL
     OR 
     sale_date IS NULL
     OR 
     sale_time IS NULL	
     OR
     customer_id IS NULL
     OR 
     gender IS NULL
     OR 
     age IS NULL
     OR 
     category IS NULL	
     OR 
     quantiy IS NULL
     OR 
     price_per_unit IS NULL
     OR 
     cogs IS NULL
     OR 
     total_sale IS NULL;


## Delete tha NULL values in dataset
DELETE FROM retail_sales
WHERE transactions_id IS NULL
     OR 
     sale_date IS NULL
     OR 
     sale_time IS NULL	
     OR
     customer_id IS NULL
     OR 
     gender IS NULL
     OR 
     age IS NULL
     OR 
     category IS NULL	
     OR 
     quantiy IS NULL
     OR 
     price_per_unit IS NULL
     OR 
     cogs IS NULL
     OR 
     total_sale IS NULL;
     
## Data exploration
## How many sales we have

SELECT COUNT(*) total_sale FROM retail_sales;

## How many unqiue category  we have

SELECT DISTINCT Category FROM retail_sales;

-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)


-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'

SELECT * FROM retail_sales;

SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022

SELECT * FROM retail_sales
WHERE category = 'Clothing' 
AND quantiy >= 4 
AND 
EXTRACT(YEAR FROM sale_date) = 2022 
AND EXTRACT(MONTH FROM sale_date) = 11;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT DISTINCT
    Category,
    COUNT(*) AS Total_order,
    SUM(total_sale) AS Total_sales
FROM
    retail_sales
GROUP BY Category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

SELECT category, ROUND(AVG(age), 0) AS AVG_age
FROM retail_sales
WHERE category = 'Beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT * FROM retail_sales
WHERE total_sale > 1000; 

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

SELECT DISTINCT gender,category,  COUNT(transactions_id) AS Total_number_trans  FROM retail_sales
GROUP BY gender, category
ORDER BY gender DESC; 

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
       year,
       month,
    avg_sale
FROM 
(    
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank1
FROM retail_sales
GROUP BY 1, 2
) as t1
WHERE rank1 = 1
ORDER BY 1, 3 DESC ;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT customer_id, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT category, COUNT(DISTINCT customer_id) AS customers
FROM retail_sales
GROUP BY category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)


WITH times AS (
SELECT * , 
CASE
WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
WHEN EXTRACT(HOUR FROM sale_time) Between 12 AND 17 THEN 'Afternoon'
ELSE 'Evening'
END AS shift
FROM retail_sales 
)

SELECT shift , COUNT(*) AS total_order
FROM times
GROUP BY shift;