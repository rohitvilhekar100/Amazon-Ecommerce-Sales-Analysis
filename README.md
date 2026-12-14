# 🛒 Amazon E-Commerce Sales Analysis

An end-to-end Data Analytics project that analyzes Amazon E-Commerce sales data using Microsoft Excel, MySQL, and Power BI to uncover meaningful business insights and support data-driven decision-making.

## 📌 Project Overview

This project focuses on analyzing e-commerce sales data to understand revenue trends, product performance, customer purchasing behavior, delivery efficiency, and product return patterns.

The project follows a complete data analytics workflow, starting with data preparation and cleaning, followed by data modeling, SQL-based business analysis, and interactive Power BI dashboard development.

## 🎯 Project Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing and low-performing products.
- Understand customer purchasing patterns.
- Evaluate product returns and their major reasons.
- Compare delivery performance across delivery types.
- Generate actionable business insights and recommendations.

## 🛠️ Tools and Technologies

- Microsoft Excel – Data exploration and preparation.
- Power BI – Interactive dashboards and data visualization.
- Power Query – Data cleaning and transformation.
- DAX – Measures and calculated columns.
- MySQL Workbench – SQL queries and business analysis.

## 🔄 Project Workflow

1. Data Collection – Imported the Orders and Customers datasets.
2. Data Cleaning – Checked missing values, duplicates, and data types.
3. Data Transformation – Prepared data for analysis using Power BI.
4. Data Modeling – Created relationships between relevant tables.
5. DAX Calculations – Developed measures for business KPIs.
6. SQL Analysis – Answered objective and subjective business questions.
7. Dashboard Development – Built interactive Power BI dashboards.
8. Business Insights – Identified trends and developed recommendations.

## 📂 Dataset Description

The project uses two Excel worksheets:

**Orders**
- Order Date and Order ID
- Delivery Date and Customer ID
- Location and Zone
- Delivery Type
- Product Category and SubCategory
- Product and Unit Price
- Shipping Fee and Order Quantity
- Sale Price
- Order Status and Return Reason
- Customer Rating

**Customers**
- Customer ID
- Customer Age
- Customer Gender

The dataset contains approximately 113,000 order records and customer information covering the period from 2015 to 2020.

## 🧹 Data Cleaning and Preparation

Data preparation included:

- Removing unnecessary columns.
- Checking missing and blank values.
- Correcting a missing product category using available product information.
- Validating date and numerical data types.
- Checking duplicate records.
- Preparing consistent data for Power BI and MySQL analysis.

## 📊 Data Modeling and DAX

Created a Power BI data model containing Orders, Customers, DateTable, measures, and CustomerRevenue tables.

Developed calculations and measures for:
- Total Revenue
- Average Rating
- Average Delivered Days
- Return Rate
- Customer Revenue
- Revenue by Year
- Year-over-Year Revenue Analysis

## 💻 SQL Analysis

Used MySQL Workbench to solve business questions and perform analytical queries.

**SQL concepts used:**
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- INNER JOIN and LEFT JOIN
- Subqueries and Correlated Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- LAG and PERCENT_RANK
- CASE Statements

## 📈 Key Performance Indicators (KPIs)

- Total Revenue
- Total Orders
- Total Customers
- Average Delivery Days
- Average Customer Rating
- Return Rate
- Top-Performing Products
- Revenue Growth

## 🔍 Key Business Insights

- Total revenue was approximately ₹107.24 million.
- The dataset contained approximately 113,000 orders.
- Phones and Tablet was the highest-revenue product category.
- Revenue increased significantly in 2020 compared with previous years.
- The top-performing product was Canon EOS 600D 18MP CMOS DSLR Camera.
- The overall return rate was approximately 27.01%.
- Quality-related issues were among the leading reasons for product returns.
- Express delivery had the shortest average delivery time at approximately 3.49 days.
- Shipped from Abroad had the longest average delivery time at approximately 15 days.

## 💡 Business Recommendations

- Focus on high-revenue products and categories.
- Improve product quality checks to reduce defective-item returns.
- Provide accurate product descriptions and images.
- Improve order fulfillment and delivery operations.
- Monitor customer ratings and return reasons.
- Develop targeted strategies for lower-performing products and categories.

## 🎓 Skills Demonstrated

- Data Cleaning and Transformation
- Exploratory Data Analysis
- SQL Query Writing
- Data Modeling
- Power Query
- DAX Calculations
- Power BI Dashboard Development
- Business Intelligence
- Data Visualization
- Business Analysis and Reporting


## 📁 Repository Structure

```text
Amazon-Ecommerce-Sales-Analysis/
│
├── Amazon_Sales_Analysis.pbix
├── Amazon_Sales_Project.sql
├── Amazon_Sales_Project.docx
├── Amazon_Sales_Project.pptx
├── README.md
└── Dashboard-Screenshots/
    ├── main-dashboard.png
    ├── product-analysis.png
    └── individual-product.png
```

## 🏁 Conclusion

This project demonstrates an end-to-end data analytics workflow using Excel, MySQL, and Power BI. It transforms raw e-commerce data into meaningful business insights through SQL analysis, data modeling, and interactive dashboards, supporting better business understanding and data-driven decisions.

## 👨‍💻 Author

**Rohit Vilhekar**

GitHub: [rohitvilhekar100](https://github.com/rohitvilhekar100)

**Technologies:** Excel | SQL | Power BI | Power Query | DAX
