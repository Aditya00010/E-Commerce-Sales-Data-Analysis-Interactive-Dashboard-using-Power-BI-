# Interactive E-Commerce Sales Analytics Dashboard using Power BI and MySQL

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.0-blue?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/Power_BI-Desktop-yellow?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI">
  <img src="https://img.shields.io/badge/SQL-Querying-orange?style=for-the-badge" alt="SQL">
  <img src="https://img.shields.io/badge/DAX-Measures-red?style=for-the-badge" alt="DAX">
</p>

---

## 📌 Project Overview
This project is an end-to-end Business Intelligence and Data Analytics project where an E-Commerce Sales dataset was migrated from a CSV file into a MySQL relational database and then connected to Microsoft Power BI to create a fully interactive analytics dashboard.

The original project used a CSV file as the data source. Instead of using static CSV files, the project was redesigned so Power BI retrieves the data directly from MySQL, making it closer to a real-world business analytics solution.

The objective was to preserve every visualization, KPI, DAX calculation, relationship, and dashboard functionality while replacing the underlying data source with a SQL database.

---

## 🎯 Project Objective
The objective of this project is to analyze an e-commerce company's sales data and provide business insights through an interactive Power BI dashboard. Instead of using a static Excel file, the project uses MySQL as the backend database, allowing Power BI to retrieve data dynamically.

The dashboard helps management analyze:
*   Overall sales performance
*   Profitability
*   Customer segments
*   Market-wise performance
*   Product category analysis
*   Geographical sales distribution
*   Year-over-Year (YoY) business growth

---

## 🛠️ Technologies Used

| Technology | Purpose |
| :--- | :--- |
| **MySQL** | Store approximately 51,000 sales records. |
| **Power BI Desktop** | Dashboard development and visualization. |
| **Power Query** | Data cleaning and transformation. |
| **DAX** | KPI calculations and business measures. |
| **Dim Calendar** | Time intelligence calculations. |
| **SQL** | Data storage and querying. |

---

## 📊 Dataset
The project uses approximately **51,000+ sales transactions** imported into MySQL. Each row represents one customer purchase.

**Columns include:**
*   `Order ID` & `Order Date`
*   `Customer ID` & `Segment`
*   `Product`, `Category` & `Subcategory`
*   `Sales`, `Profit`, `Quantity` & `Discount`
*   `Country`, `State`, `City`, `Market` & `Region`

---

## 💡 Why MySQL Instead of Excel?
Originally the dashboard used Excel. Converting the entire dataset into MySQL offers major advantages:
*   **Centralized Database**: One source of truth for the entire organization.
*   **Faster Querying**: Relational indexing improves query performance.
*   **Better Scalability**: Supports larger datasets beyond Excel's row limits.
*   **Dynamic Refresh**: Automated data refresh directly from database updates.
*   **Industry-Standard**: Simulates real-world enterprise BI environments.

---

## 🗄️ Database Design
The database consists of one primary fact table: `ecommerce_sales` storing transactional information.
*   **Database Name**: `ecommerce_sales_db`
*   **Table Name**: `ecommerce_sales`

### 📅 Calendar Dimension
Created inside Power BI, it contains columns like `Date`, `Year`, `Quarter`, `Month`, `Month Name`, and `Weekday`. This calendar dimension acts as a date lookup table to enable:
*   Previous Year calculations
*   Year-over-Year Growth
*   Time Intelligence

---

## 🔄 Data Flow
```
MySQL Database ──► Power BI ──► Power Query (ETL) ──► Data Model (Star Schema) ──► DAX Measures ──► Interactive Dashboard
```

---

## 📥 Data Import Process

1. **Database Setup**: Created a MySQL database and table schema matching the dataset structure.
2. **Importing Data**: Cleaned and loaded all **51,290 records** into the MySQL table.
   * *Verification Query:*
     ```sql
     SELECT COUNT(*) FROM ecommerce_sales; -- Output: 51290
     ```
3. **Power BI Connection**: 
   * Connected Power BI to MySQL using **Get Data** ➔ **MySQL Database**.
   * Selected `localhost` and `ecommerce_sales_db` and imported the dataset in **Import Mode**.

---

## 🧹 Data Cleaning (Power Query)
Performed critical ETL transformations inside Power Query:
*   Removed null and empty values.
*   Verified and cast data types for numeric, decimal, and string columns.
*   Converted transaction dates into clean `DATE` formats.
*   Checked and removed duplicate rows.
*   Standardized column naming conventions.

---

## 📐 Data Modeling
Created a star schema relationship between the date dimension and the transaction fact table:
```
Dim_Calendar[Date]  (1)  ───────►  (Many)  Ecommerce Sales[Order Date]
```
*   **Relationship Settings**: One-to-Many (`1:*`), Single Direction, Active.
*   **Date Table Settings**: Designated `Dim_Calendar` as the official Date Table to support DAX time-intelligence calculations.

---

## 📝 DAX Measures
Several key business measures were created using DAX:

*   **Total Sales**: Calculates the total revenue.
    ```dax
    Total Sales = SUM('Ecommerce Sales'[Sales])
    ```
*   **Total Profit**: Calculates total company profit.
    ```dax
    Total Profit = SUM('Ecommerce Sales'[Profit])
    ```
*   **Total Quantity**: Calculates total units sold.
    ```dax
    Total Quantity = SUM('Ecommerce Sales'[Quantity])
    ```
*   **Profit Margin**: Displays profitability percentage.
    ```dax
    Profit Margin = DIVIDE([Total Profit], [Total Sales])
    ```
*   **Previous Year Sales**: Retrieves sales from the same period of the prior year.
    ```dax
    Previous Year Sales = CALCULATE([Total Sales], SAMEPERIODLASTYEAR('Dim_Calendar'[Date]))
    ```
*   **YoY Difference**: Absolute revenue growth.
    ```dax
    YoY Difference = [Total Sales] - [Previous Year Sales]
    ```
*   **YoY %**: Percentage revenue growth.
    ```dax
    YoY % = DIVIDE([YoY Difference], [Previous Year Sales])
    ```

---

## 🖥️ Dashboard Structure & Walkthrough

### Page 1: Overview Dashboard
*Provides a high-level summary of the company's performance metrics.*

![alt text](<Screenshot 2026-07-12 000201-1.png>)

*   **KPI Cards**: Displays `Total Sales`, `Total Profit`, `Profit Margin`, and `Total Quantity`. Each card also dynamically outputs the **Previous Year**, **YoY Difference**, and **YoY %** metrics.
*   **Sales by Market Over Time**: A detailed trend area chart showing quarterly sales across global markets (*Africa*, *Asia Pacific*, *Europe*, *LATAM*, and *USCA*).
*   **Sales & Profit Margin Trend**: Analyzes annual sales and profit margins over the years.
*   **Sales & Quantity by Category**: Identifies top product categories (*Body care*, *Home and Accessories*, *Make up*, *Hair care*, *Face care*).

---

### Page 2: Market Dashboard
*Deep geographical and market breakdown of sales performance.*

![alt text](<Screenshot 2026-07-12 000225.png>)

*   **Customer Distribution Map**: Interactive visual using coordinates (`Latitude` and `Longitude`) to show customer presence.
*   **Sales by Market**: Evaluates and compares sales across global markets.
*   **Market vs. Category**: Displays category performance broken down by market segment.
*   **Most Profitable Market**: Highlights profit share contribution per region using interactive pie charts.

---

### Page 3: Product & Customer Dashboard
*Detailed tracking of products, customers, and discount impact.*

![alt text](<Screenshot 2026-07-12 000235.png>)

*   **Customer/Order KPIs**: Displays `No of Customers`, `No of Orders`, `Average Order Value`, and `Average Discount`.
*   **Sales & Profit by Segment**: Compares behavior across customer segments (*Corporate*, *Consumer*, *Self-Employed*).
*   **Profitability by Category**: Highlights product categories generating the highest profits.
*   **Discount vs. Profitability**: Scatter chart showing how higher discounts reduce the overall profit margin.

---

## 🎛️ Interactive Filters & Slicers
Users can filter the entire dashboard interactively using:
*   **Year/Month**
*   **Location** (Market / Country)
*   **Category**
*   **Segment**

---

## 📈 Key Business Insights
1. **Asia Pacific** generates the highest sales volume.
2. **Corporate Customers** contribute the largest portion of total revenue.
3. **Body Care** is the top-performing category in sales.
4. **Discount Impact**: Offering high promotional discounts negatively impacts profit margins, sometimes pushing transactional profits below zero.
5. **Trend Variation**: Sales trends show distinct seasonal patterns varying across global markets over time.

---

## ⚡ Challenges Faced & Solved
*   **Connector Configuration**: Installed and configured the 64-bit MySQL Connector for Power BI.
*   **Source Migration**: Rebuilt query paths and connections to transition the source from static spreadsheets to a dynamic MySQL database.
*   **Geographic Visual Repair**: Recreated broken hierarchies and configured geographic data categories (Country, State, City) for correct map plotting.
*   **Time-Intelligence Setup**: Solved YoY growth bugs by establishing proper relationships between `Dim_Calendar` and the Sales table and marking the calendar as the primary Date Table.
*   **ETL Auditing**: Discovered and resolved workbench truncation issues to ensure all **51,290 records** were perfectly loaded.

---

## 💼 Real-World Applications
This dashboard enables businesses to:
*   Monitor daily, monthly, and yearly revenue metrics.
*   Identify high-value customer segments and top-selling categories.
*   Optimize discounting strategies by analyzing discount vs. margin scatter trends.
*   Support strategic decision-making with dynamic data updates.
