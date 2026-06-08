# SQL Retail Sales Analysis

## 📊 Project Overview

This project performs a comprehensive analysis of retail sales data using SQL. It includes data cleaning, exploration, and business intelligence queries to answer key questions about sales performance, customer behavior, and revenue trends.

## 📁 Dataset

The dataset contains retail transaction records with the following columns:

| Column | Type | Description |
|--------|------|-------------|
| `transactions_id` | INT | Unique identifier for each transaction |
| `sale_date` | DATE | Date of the sale |
| `sale_time` | TIME | Time of the sale |
| `customer_id` | INT | Unique customer identifier |
| `gender` | VARCHAR | Customer gender (Male/Female) |
| `age` | INT | Customer age |
| `category` | VARCHAR | Product category (Clothing, Beauty, Electronics) |
| `quantity` | INT | Number of items purchased |
| `price_per_unit` | INT | Price of each unit |
| `cogs` | DECIMAL | Cost of goods sold |
| `total_sale` | INT | Total sale amount |

## 🗂️ Files in Repository

- **SQL Retail Sales.sql** - Contains all SQL queries for data cleaning and analysis
- **SQL - Retail Sales Analysis_utf .csv** - Raw dataset with transaction records
- **README.md** - Project documentation

## 🔧 Setup Instructions

### 1. Create Database
```sql
CREATE DATABASE Retail_sales;
USE Retail_sales;
```

### 2. Create Table
```sql
CREATE TABLE retail_sales(
    transactions_id INT NOT NULL,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(20),	
    age INT,
    category VARCHAR(20),
    quantiy INT,
    price_per_unit INT,
    cogs DECIMAL,
    total_sale INT
);
```

### 3. Import Data
Import the CSV file into the `retail_sales` table using your SQL tool's import functionality.

## 🧹 Data Cleaning

The project includes queries to identify and remove NULL values:

```sql
-- Check for NULL values
SELECT * FROM retail_sales
WHERE transactions_id IS NULL OR sale_date IS NULL OR sale_time IS NULL
   OR customer_id IS NULL OR gender IS NULL OR age IS NULL
   OR category IS NULL OR quantiy IS NULL OR price_per_unit IS NULL
   OR cogs IS NULL OR total_sale IS NULL;

-- Delete rows with NULL values
DELETE FROM retail_sales
WHERE transactions_id IS NULL OR sale_date IS NULL OR sale_time IS NULL
   OR customer_id IS NULL OR gender IS NULL OR age IS NULL
   OR category IS NULL OR quantiy IS NULL OR price_per_unit IS NULL
   OR cogs IS NULL OR total_sale IS NULL;
```

## 📈 Business Questions & Analysis

### Q.1 Sales on Specific Date (2022-11-05)
Retrieve all columns for sales made on '2022-11-05'
```sql
SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### Q.2 Clothing Sales in November 2022
Find all transactions where category is 'Clothing', quantity >= 4, in November 2022
```sql
SELECT * FROM retail_sales
WHERE category = 'Clothing' 
  AND quantiy >= 4 
  AND EXTRACT(YEAR FROM sale_date) = 2022 
  AND EXTRACT(MONTH FROM sale_date) = 11;
```

### Q.3 Total Sales by Category
Calculate total sales for each product category
```sql
SELECT DISTINCT
    Category,
    COUNT(*) AS Total_order,
    SUM(total_sale) AS Total_sales
FROM retail_sales
GROUP BY Category;
```

### Q.4 Average Age - Beauty Customers
Find the average age of customers who purchased from the 'Beauty' category
```sql
SELECT category, ROUND(AVG(age), 0) AS AVG_age
FROM retail_sales
WHERE category = 'Beauty';
```

### Q.5 High-Value Transactions
Find all transactions where total_sale > 1000
```sql
SELECT * FROM retail_sales
WHERE total_sale > 1000;
```

### Q.6 Transactions by Gender & Category
Get the total number of transactions by gender in each category
```sql
SELECT DISTINCT gender, category, COUNT(transactions_id) AS Total_number_trans
FROM retail_sales
GROUP BY gender, category
ORDER BY gender DESC;
```

### Q.7 Best Selling Month by Year
Calculate average sales for each month and identify the best-selling month per year
```sql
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
ORDER BY 1, 3 DESC;
```

### Q.8 Top 5 Customers
Find the top 5 customers based on highest total sales
```sql
SELECT customer_id, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

### Q.9 Unique Customers per Category
Find the number of unique customers who purchased from each category
```sql
SELECT category, COUNT(DISTINCT customer_id) AS customers
FROM retail_sales
GROUP BY category;
```

### Q.10 Sales Shifts Analysis
Create shifts (Morning ≤12, Afternoon 12-17, Evening >17) and count orders per shift
```sql
WITH times AS (
    SELECT * , 
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) Between 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift
    FROM retail_sales 
)
SELECT shift, COUNT(*) AS total_order
FROM times
GROUP BY shift;
```

## 📊 Key Insights

- **Categories**: Clothing, Beauty, Electronics
- **Time Period**: Data spans 2022-2023
- **Data Quality**: Includes NULL value removal for data integrity
- **Analysis Focus**: Sales trends, customer demographics, revenue by category and time

## 🛠️ Technologies Used

- **SQL** - Data analysis and querying
- **Database**: SQL Server / MySQL / PostgreSQL compatible
- **Data Source**: CSV format retail transaction records

## 📝 Notes

- Some rows contain NULL values that are removed during data cleaning
- Age information is available for demographic analysis
- Sales data includes both quantity and revenue metrics (COGS and total_sale)
- Time-based analysis enables shift and temporal pattern discovery

## 🎯 Future Enhancements

- Add visualizations using Tableau/Power BI
- Implement customer segmentation
- Develop predictive models for sales forecasting
- Create dashboards for real-time monitoring
- Add profit margin analysis

## 📧 Contact

For questions or feedback about this analysis, please reach out through the repository.

---

**Last Updated**: 2024 | **Status**: Active
