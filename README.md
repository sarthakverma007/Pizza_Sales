# Pizza Sales Performance Analysis (SQL)

Project Overview

This project focuses on analyzing a year's worth of sales data from a fictional pizza place. Using Structured Query Language (SQL), the dataset was queried to extract actionable insights regarding sales performance, customer purchasing behavior, pizza popularity, and peak operational times.

The goal of this analysis is to optimize inventory management, improve staffing during peak hours, and maximize revenue through targeted menu engineering.

# Key Business Question Adressed

- Analyze overall sales performance.
  
- Identify top-selling pizzas and categories.
  
- Calculate revenue and average order value.
  
- Understand customer ordering behavior.
  
- Perform time-based sales analysis.
  
- Practice SQL querying techniques for data analysis.

# Tech Stack & Tools

Language: SQL

Database Management System: [e.g., MySQL]

# Dataset Description

The dataset includes the following main tables:

orders: Contains the order_id, date, and time of each transaction.

order_details: Connects orders to specific pizzas, tracking quantity and linking to pizza identifiers.

pizzas: Contains the pizza_id, size, price, and links to the broader pizza type.

pizza_types: Contains the name, category (e.g., Classic, Supreme, Veggie, Chicken), and ingredients.

# SQL Concepts Covered

* This project demonstrates the use of:

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- LIMIT
- Aggregate Functions
  - SUM()
  - AVG()
  - COUNT()
  - MAX()
  - MIN()
- Aliases

# Key Metrics Calculated

- Total Orders
- Total Revenue
- Total Pizzas Sold
- Average Order Value
- Average Pizzas per Order
- Revenue by Category
- Revenue by Pizza Size
- Monthly Sales

# How to Run

1. Clone the repository.

```bash
git clone https://github.com/sarthakverma007/Pizza-Sales-SQL.git
```

2. Open MySQL Workbench.

3. Create a database.

```sql
CREATE DATABASE pizza_sales;
USE pizza_sales;
```

4. Import all CSV files into their respective tables.

5. Execute the SQL scripts.

# Skills Demonstrated

- SQL Query Writing
- Data Cleaning
- Data Analysis
- Relational Database Management
- Business Intelligence
- Analytical Thinking
- Problem Solving

# Future Improvements

- Create interactive Power BI dashboard.
- Build Tableau dashboard.
- Perform customer segmentation.
- Predict future sales using machine learning.
- Automate report generation.

