# Cosmetics Sales Data Analysis (SQL & Tableau)

## Project Overview
This project analyzes cosmetics sales data to identify revenue trends, top-performing products, country-wise performance, and salesperson contributions. The analysis follows an end-to-end data analytics workflow, starting from raw data cleaning using SQL and ending with business-focused analysis and visualization using Tableau.

## Dataset
- *Source:* Kaggle – Cosmetics Sales Dataset  
- *Description:*  
  The dataset contains sales transaction data including:
  - Sales person
  - Country
  - Product
  - Sales amount
  - Boxes shipped
  - Sales date

The raw dataset was imported directly into MySQL for further processing.

## Tools Used
- *MySQL* – Data cleaning and analysis
- *Tableau* – Data visualization
- *GitHub* – Version control and project documentation

## Business Questions
1. How does total revenue change on a monthly basis?
2. Which products contribute the most to overall revenue?
3. Which countries generate the highest sales?
4. Who are the top-performing salespersons?
5. Is there a relationship between boxes shipped and revenue?

## Data Cleaning (SQL)
The raw dataset was cleaned and prepared for analysis using SQL. The following steps were performed:
- Renamed columns to improve consistency and readability
- Converted date fields into proper DATE format
- Standardized text values to avoid inconsistencies
- Checked and handled missing values
- Created a cleaned table (cleaned_cosmetics_sales) for analysis

All data cleaning queries are documented in:
sql/01_data_cleaning.sql
## Data Analysis (SQL)
After cleaning, business-focused analysis was performed on the cleaned dataset to answer key questions such as:
- What is the total revenue generated?
- Which countries contribute the most to overall revenue?
- Which products generate the highest sales?
- How do different salespersons perform?
- How does revenue change over time (daily and monthly trends)?
- Which products have the highest demand based on boxes shipped?

These analysis queries help uncover patterns, trends, and performance drivers within the business.

All analysis queries are documented in:
sql/02_analysis_queries.sql
## Key Insights
- Revenue is concentrated in a few top-performing countries
- Certain products contribute a significant portion of total sales
- Salesperson performance varies across regions
- Monthly revenue trends reveal seasonal patterns and fluctuations
- High-demand products can be identified through boxes shipped

## Tableau Dashboard
The cleaned data was visualized using Tableau to present insights in an intuitive and interactive manner. The dashboards include:
- Revenue by country
- Monthly revenue trends
- Top products by revenue
- Salesperson performance

(Tableau dashboard screenshots or Tableau Public link can be added here.)

## Conclusion
This project demonstrates a complete data analysis workflow using SQL and Tableau, from raw data cleaning to meaningful business insights and visualization. The findings can support data-driven decision-making related to sales strategy, inventory planning, and regional focus.
