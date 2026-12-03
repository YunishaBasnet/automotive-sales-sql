
# Automotive Sales SQL Database

### Relational Database Design & Business Data Management

![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Data Modeling](https://img.shields.io/badge/Data_Modeling-008080?style=for-the-badge)
![Data Analytics](https://img.shields.io/badge/Data_Analytics-FF6F00?style=for-the-badge)

## Project Overview

This academic group project explores the design and
implementation of a relational database for Friendly Cars,
an automotive dealership.

The database integrates vehicle inventory, customer
information, sales transactions, salesperson performance,
and customer satisfaction data.

## Business Objectives

- Organize vehicle and customer information.
- Manage automotive sales transactions.
- Track salesperson performance and commissions.
- Retrieve customer and vehicle information.
- Maintain customer satisfaction records.
- Audit changes to vehicle list prices.

## Database Structure

| Table | Purpose |
| --- | --- |
| PriceSticker | Vehicle information and pricing |
| VehicleOptions | Vehicle options and colors |
| CustomerData | Customer information |
| BillOfSale | Sales transactions |
| LicenseTaxInsuranceDocuments | Licensing, tax and insurance records |
| SalespersonPerformanceReport | Sales and commission records |
| CustomerSatisfactionSurvey | Customer feedback |
| PriceStickerAudit | Vehicle price change history |

## SQL Skills Demonstrated

- Relational database design
- Entity-relationship modeling
- Database normalization and BCNF concepts
- Primary and foreign keys
- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Multi-table INNER JOIN queries
- SQL views
- Database triggers
- Data integrity and auditing

## SQL Implementation

### Customer Information View

Creates a reusable view for retrieving customer information.

### SUV Customer Analysis

Uses multi-table joins to retrieve customer information
and vehicle feedback for SUV purchases.

### Vehicle Price Auditing

Implements a database trigger designed to record changes
to vehicle list prices, including previous prices,
updated prices and timestamps.

## Business Analytics

The `business_analysis.sql` file contains 10 SQL
queries addressing automotive dealership business
questions.

### Analytical Techniques

- Aggregate functions: SUM, AVG, COUNT
- GROUP BY and ORDER BY
- Multi-table joins
- CASE WHEN statements
- Subqueries
- Common Table Expressions (CTEs)
- Window functions and ranking
- Revenue contribution analysis
- Sales and commission analysis

### Sample Dataset Insights

| KPI | Value |
| --- | ---: |
| Total Sales Revenue | $118,000 |
| Average Sale Price | $23,600 |
| Vehicles Sold | 5 |
| Unique Customers | 5 |
| SUV Revenue | $51,000 |

SUVs account for approximately 43.22% of the
recorded transaction revenue.

These findings are based on a small academic
sample dataset and are intended to demonstrate
SQL analytical techniques rather than represent
actual dealership performance.



## Project Files

| File or Folder | Description |
| --- | --- |
| [Database Setup](sql/fpm.sql) | Database schema, sample data, views and triggers |
| [Business Analysis](sql/business_analysis.sql) | Business analytics and sales KPIs |
| [Diagrams](diagrams/) | Database design diagrams |
| [Documentation](documentation/) | Academic project documentation |


## Tools and Technologies

- MySQL
- SQL
- Draw.io
- Relational Database Management Systems

## Limitations and Future Improvements

- Correct salesperson foreign-key relationships.
- Improve database constraints and script reliability.
- Expand the sample dataset.
- Add analytical queries for sales revenue,
  vehicle performance and customer behavior.
- Introduce CTEs and window functions.
- Develop a business intelligence dashboard.

## Academic Context

Completed as a collaborative Computer Science
coursework project at San Francisco Bay University.

The project demonstrates practical applications of
relational database design and SQL programming.
