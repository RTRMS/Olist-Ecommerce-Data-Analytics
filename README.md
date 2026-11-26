# Brazilian E-Commerce Data Analytics Project

## 1. Project Overview

This project focuses on analyzing the Brazilian E-Commerce Public Dataset by Olist to understand business performance, customer behavior, sales trends, payment preferences, product category performance, and delivery operations.

The project uses multiple data analytics tools to demonstrate an end-to-end data analysis workflow, from data exploration and cleaning to SQL analysis and interactive dashboard development.

## 2. Project Objectives

The main objectives are:

- Analyze overall e-commerce sales and revenue performance.
- Identify top-performing product categories.
- Understand customer distribution across Brazilian states.
- Analyze payment methods and customer preferences.
- Evaluate order delivery performance.
- Identify customer satisfaction patterns through review scores.
- Present meaningful business insights through visualizations and dashboards.

## 3. Dataset

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

The dataset contains information about orders, customers, products, sellers, payments, and reviews from an online marketplace in Brazil.

**Main datasets used:**
- Orders
- Order Items
- Customers
- Products
- Sellers
- Order Payments
- Order Reviews
- Product Category Translation

**Dataset size:** Approximately 100,000 orders.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data exploration, cleaning, and preliminary analysis |
| Python | Data cleaning, exploratory data analysis, and visualization |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Database management and SQL analysis |
| Power BI | Interactive dashboard development |

## 5. Project Workflow

### Step 1: Data Exploration and Cleaning — Excel

- Explored the datasets and their structure.
- Checked for missing values and duplicate records.
- Examined order statuses and delivery information.
- Calculated preliminary business metrics.

### Step 2: Exploratory Data Analysis — Python

- Loaded datasets using Pandas.
- Inspected data types, dimensions, and missing values.
- Converted date columns into datetime format.
- Created calculated columns for delivery time and delivery delay.
- Analyzed monthly revenue, product categories, customer locations, payment methods, and delivery performance.
- Created visualizations to identify business trends.

### Step 3: Database Analysis — MySQL

- Imported the datasets into a MySQL database.
- Created and queried the `olist_ecommerce` database.
- Used SQL aggregations, joins, grouping, and filtering.
- Analyzed revenue, average order value, customer behavior, product categories, payment methods, and delivery performance.
- Performed data quality checks.

### Step 4: Dashboard Development — Power BI

Developed an interactive business performance dashboard containing:

- Total Orders
- Total Revenue
- Unique Customers
- Average Order Value
- Delivery Success Rate
- Monthly Revenue Trend
- Top 10 Product Categories
- Orders by State
- Payment Method Analysis
- Delivery Performance

## 6. Key Business Insights

The analysis revealed the following findings:

1. **Order Volume:** The dataset contains 99,441 orders.

2. **Revenue:** Total product revenue calculated from order item prices was approximately R$16.01 million.

3. **Customer Base:** The analysis identified 96,096 unique customers.

4. **Average Order Value:** The average order value was approximately R$160.99, based on product revenue divided by orders.

5. **Order Delivery:** Approximately 97.02% of orders had a delivered status.

6. **Product Categories:** Health & Beauty was the highest-revenue product category, generating approximately R$1.26 million in product sales.

7. **Geographical Distribution:** São Paulo (SP) had the highest customer order volume, with 41,746 orders.

8. **Payment Preferences:** Credit cards were the most frequently used payment method, accounting for 76,795 payment records.

9. **Customer Reviews:** Approximately 77% of reviews had ratings of 4 or 5 stars.

10. **Delivery Performance:** Among orders with both actual and estimated delivery dates, approximately 91.89% were delivered on or before the estimated date.

## 7. Project Structure

The project is organized into the following folders:

```text
Data Analytics Project/
│
├── Ecommerce data analytics excel/
│
├── python code outputs/
│
├── sql powerbi/
│
└── Documentation/
    └── README.md
```

## 8. Important Notes and Limitations

- The dataset represents historical marketplace transactions, primarily from 2016 to 2018.
- September and October 2018 contain partial-month data.
- Missing delivery timestamps were not treated as completed delivery records.
- Revenue calculated using order item prices excludes freight charges.
- Payment values and product item prices represent different financial measures.
- Delivery success rate and on-time delivery rate use different definitions and should not be interpreted as the same metric.
- Repeat-customer analysis uses the unique customer identifier across order records.

## 9. Conclusion

This project demonstrates how multiple data analytics tools can be combined to transform raw e-commerce data into meaningful business insights.

By using Excel, Python, MySQL, and Power BI, the project covers important stages of the data analytics lifecycle, including data exploration, data quality assessment, exploratory analysis, SQL querying, business intelligence, and dashboard reporting.

The findings can help stakeholders understand sales performance, customer distribution, product demand, payment preferences, and delivery efficiency.
## Power BI Dashboard

![Olist E-Commerce Dashboard](Olist_Dashboard.png)
---

**Project Domain:** E-Commerce Analytics  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist  
**Tools:** Excel | Python | MySQL | Power BI
