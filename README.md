# World Layoffs Data Analysis Using MySQL

## Project Overview

This project focuses on data cleaning and exploratory data analysis (EDA) of a global layoffs dataset using MySQL. The objective is to transform raw data into a structured dataset and identify meaningful trends in workforce layoffs across companies, industries, countries, and time periods.

## Project Objectives

- Clean and prepare raw data for analysis.
- Identify and remove duplicate records.
- Standardize inconsistent data.
- Handle missing and null values.
- Analyze global layoff trends.
- Identify the most affected companies, industries, and countries.
- Generate meaningful business insights using SQL.

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- GitHub
- CSV Dataset

## Dataset Description

The dataset contains information about layoffs across various companies worldwide.

| Column | Description |
|---|---|
| company | Name of the company |
| location | Company location |
| industry | Industry category |
| total_laid_off | Number of employees laid off |
| percentage_laid_off | Proportion of employees laid off |
| date | Date of the layoff |
| stage | Company funding stage |
| country | Country of operation |
| funds_raised_millions | Funds raised in millions |

## Data Cleaning

The data-cleaning workflow includes:

1. Creating staging tables to preserve the original dataset.
2. Identifying duplicates using ROW_NUMBER().
3. Removing duplicate records.
4. Standardizing inconsistent values.
5. Handling null and blank values.
6. Converting columns into appropriate data types.
7. Removing unnecessary rows and columns.

## Exploratory Data Analysis

The analysis focuses on answering the following business questions:

- Which companies reported the highest layoffs?
- Which industries were most affected?
- Which countries experienced the highest layoffs?
- Which companies reported 100% workforce layoffs?
- How did layoffs change over the years?
- What are the monthly and yearly layoff trends?
- How do layoffs vary across company funding stages?
- What is the cumulative number of reported layoffs over time?
- Which companies ranked highest in layoffs each year?

## SQL Concepts Demonstrated

- SELECT and WHERE
- GROUP BY and HAVING
- ORDER BY
- Aggregate Functions
- JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- DENSE_RANK()
- Subqueries
- String Functions
- Date Functions
- Data Manipulation Language (DML)
- Data Definition Language (DDL)

## Repository Structure

| File | Description |
|---|---|
| layoffs.csv | Original raw dataset |
| data cleaning.sql | SQL queries for data cleaning |
| Exploratory Data Analysis Using MySQL.sql | SQL queries for exploratory data analysis |
| README.md | Project documentation |

## How to Run the Project

1. Download the dataset and SQL files from this repository.
2. Open MySQL Workbench.
3. Create a database named world_layoff.
4. Import layoffs.csv into the layoffs table.
5. Execute the data-cleaning SQL script.
6. Execute the exploratory data analysis SQL script.
7. Review the query results and interpret the findings.

## Conclusion

This project demonstrates the practical application of SQL in transforming raw data into meaningful business information. It highlights data preparation, analytical querying, trend identification, and problem-solving skills relevant to data analytics.

## Acknowledgements

This project was developed as a hands-on SQL learning project inspired by Alex The Analyst's SQL Data Analytics tutorial series.
