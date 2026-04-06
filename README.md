# ABC Analysis of Jewelry E-commerce Sales
![Dashboard](jewelry-abc-analysis/dashboard/dashboard.png)
🔗 **[View Interactive Dashboard](https://lookerstudio.google.com/reporting/52354b00-89d7-4e6a-a215-06b607322324)**

## Project Overview
This project focuses on analyzing sales performance for a jewelry e-commerce store using SQL (PostgreSQL) and data visualization in Google Looker Studio. The primary goal is to categorize the product assortment using the ABC Analysis (based on the Pareto Principle) to optimize inventory management and marketing strategies.

## Tools
- Database: PostgreSQL
- Tools: DBeaver, Google Sheets (Initial Pre-processing)
- Vizualization: Google Looker Studio
- SQL Techniques: CTEs(Common Table Expressions), Windown Functions, Data Cleaning

## Repository Structure
- cleaning_and_exploration.sql: script prepares raw jewelry sales data by handling missing values, removing duplicates, standardizing fields, and transforming data types to ensure it is clean and ready for analysis.
- abc_analysis.sql: the core analytical script calculating cumulative revenue shares and assigning A/B/C classes.
- dashboard.png: A screenshot of the final analytical report.

## Workflow & Metodology 
### Data Cleaning & ETL
- Challenge: The raw CSV file contained irregular line breaks and encoding issues that caused data shifts.
- Solution: Cleaned the source file using Google Sheets before importing it into PostgreSQL.
- Outcome: Removed duplicate transactions and standardized the category_name and brand columns. Performed outlier detection on the price column to ensure financial accuracy.

### Analytical Approach (SQL)
Used the Pareto Principle (80/20 Rule) to segment the data. I calculated the cumulative revenue share using SQL Window Functions:
- Category A (Top 80%): Critical products that drive the business.
- Category B (Next 15%): Stable performers.
- Category C (Bottom 5%): Low-margin or slow-moving items.

### Data Visualization
Developed an interactive dashboard in Looker Studio featuring:
- Executive Summary: Key KPIs including total revenue, total orders, average order value (AOV), and number of products.
- PProduct Mix Analysis: Revenue distribution across product subcategories.
- ABC Analysis: Pie chart and table highlighting revenue concentration and category classification (A, B, C).

## Key Business Insights
- Revenue Drivers: Earrings and rings are the primary revenue drivers, contributing over 66% of total revenue. These categories should be prioritized in marketing and inventory strategies.
- Optimization Opportunity: A large portion of subcategories falls into Category C and contributes minimally to revenue, indicating opportunities to streamline product offerings.
- Data Quality Gap: A noticeable share of revenue is classified as "Unknown," suggesting gaps in product categorization and the need for improved data entry processes.
