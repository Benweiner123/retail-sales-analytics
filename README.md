# Retail Sales Analytics

## Project Overview
This project analyzes retail sales data to identify key drivers of sales and profitability across customers, products, geographic markets, and discount levels.

I used SQL to query and aggregate transaction-level data, Excel to organize results and develop business insights and recommendations, and Power BI to create an interactive dashboard for exploring performance.

## Tools Used
- SQL (SQLite)
- Microsoft Excel
- Power BI
- DAX

## Analysis
The analysis focused on four main areas:
- **Customer Performance:** Identified top customers by sales, profit, and order volume, while investigating high-revenue customers generating negative profit margins.
- **Product Performance:** Analyzed sales and profitability by product, category, and sub-category to identify major profit drivers and loss-generating products.
- **Regional Performance:** Compared sales, profit, profit margins, and order activity across states and investigated the sources of losses in underperforming markets.
- **Discount & Profitability:** Evaluated how profitability changes across discount levels and identified sub-categories with significant losses associated with high discounting.

## Key Findings
- The dataset generated approximately **$2.3M in total sales** and **$286K in total profit**, representing a **12.47% overall profit margin** across **5,009 unique orders**.
- Technology generated the highest category profit at approximately **$145K**, followed by Office Supplies at approximately **$122K**, while Furniture generated only about **$18K**.
- Many high-sales states also generated overall losses. Texas produced the largest total loss despite ranking among the highest states in total sales.
- Profitability deteriorated substantially at higher discount levels. Transactions discounted **30% or more were generally associated with negative profitability**, although results varied by product sub-category.
- The analysis suggests that discount policies should be evaluated by product and market rather than applying the same discount strategy across the business.

## Power BI Dashboard
The interactive Power BI dashboard tracks:
- Total Sales
- Total Profit
- Profit Margin
- Unique Orders
- Unique Customers
- Average Discount

The dashboard also provides visual analysis of profitability by category, sub-category, state, and discount level, with interactive Category and Region filters.

## Repository Contents

- `retail_sales_analysis.sql` - SQL queries used for customer, product, regional, and discount analysis
- `Retail Analysis Results.xlsx.xlsx` - Excel workbook containing analysis results, insights, and business recommendations
- `Retail Sales Analytics Dashboard.pbix` - Interactive Power BI dashboard
- `Sample - Superstore (2).csv` - Source dataset
