# Walmart Sales Data Analysis | Python & SQL

## Project Overview

This project is an end-to-end data analysis solution designed to extract meaningful business insights from Walmart sales data using Python, MySQL, and PostgreSQL.

The project focuses on data extraction, data cleaning, data transformation, feature engineering, database integration, and advanced SQL querying to solve real-world business problems.

The main objective is to analyze Walmart sales transactions, understand customer purchasing behavior, identify top-performing product categories, evaluate branch performance, and generate actionable business insights.

## Tools & Technologies

- **Python:** Data processing and analysis
- **Pandas:** Data manipulation and cleaning
- **NumPy:** Numerical operations
- **MySQL:** Database management and SQL analysis
- **PostgreSQL:** Database management and SQL analysis
- **SQLAlchemy:** Database connectivity
- **Kaggle API:** Dataset downloading
- **VS Code:** Development environment
- **Git & GitHub:** Version control and project publishing

## Dataset

**Dataset Source:** [Walmart Sales Dataset - Kaggle](https://www.kaggle.com/datasets/najir0123/walmart-10k-sales-datasets)

The dataset contains Walmart sales transaction records, including information about branches, cities, product categories, payment methods, customer ratings, quantities, and sales amounts.

## Project Workflow

### 1. Environment Setup

- Set up Visual Studio Code.
- Install Python and the required libraries.
- Configure MySQL and PostgreSQL.
- Create an organized project directory.

### 2. Kaggle API Configuration

- Create a Kaggle account.
- Download the Kaggle API token (`kaggle.json`).
- Configure API credentials locally.
- Download the dataset using the Kaggle CLI.

### 3. Data Collection

- Download the Walmart sales dataset from Kaggle.
- Store the raw dataset in the `data/` directory.

### 4. Data Loading and Exploration

Loaded the dataset into a Pandas DataFrame and performed initial exploration using:

- `head()`
- `info()`
- `describe()`
- `isnull().sum()`
- `duplicated().sum()`

This helped understand the dataset structure, column types, missing values, and potential inconsistencies.

### 5. Data Cleaning

Performed the following data cleaning operations:

- Identified and removed duplicate records.
- Handled missing values.
- Corrected inconsistent data types.
- Cleaned and standardized numerical and currency columns.
- Validated the cleaned dataset.

### 6. Feature Engineering

Created a new column called `total_amount` to calculate the total value of each transaction.

**Formula:**

`total_amount = unit_price * quantity`

This additional column simplifies revenue calculations and further SQL analysis.

### 7. Database Integration

- Established database connections using SQLAlchemy.
- Loaded cleaned data into MySQL and PostgreSQL.
- Created database tables.
- Verified successful data insertion.

### 8. SQL Analysis and Business Problem Solving

Used advanced MySQL queries, including:

- Aggregate functions
- GROUP BY and ORDER BY
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- RANK() and DENSE_RANK()
- Date and time functions
- Revenue and profitability calculations

## SQL Business Analysis

The following business questions were investigated using SQL.

### 1. Database Exploration

- Created the Walmart database.
- Explored tables and transaction records.
- Counted total transactions.
- Identified distinct payment methods.
- Counted distinct branches.
- Identified the maximum quantity sold in a transaction.

### 2. Payment Method Analysis

- Identified all available payment methods.
- Calculated the number of transactions for each payment method.
- Calculated total quantities sold through each payment method.

**Business Insight:** Understand customer payment preferences and identify the most frequently used payment methods.

### 3. Highest-Rated Product Category by Branch

- Calculated average ratings for each product category within every branch.
- Used the `RANK()` window function to identify the highest-rated category in each branch.

**Business Insight:** Understand customer satisfaction and identify the best-rated product categories across branches.

### 4. Busiest Day of the Week by Branch

- Analyzed transaction volumes across weekdays.
- Ranked weekdays based on transaction counts for each branch.

**Business Insight:** Identify the busiest shopping days and understand customer traffic patterns across branches.

### 5. Total Quantity Sold by Payment Method

- Calculated the total quantity of products sold through each payment method.

**Business Insight:** Determine which payment methods are associated with the highest sales quantities.

### 6. Product Ratings by City and Category

- Calculated average, minimum, and maximum ratings.
- Compared customer ratings across different cities and product categories.

**Business Insight:** Evaluate customer satisfaction and identify categories with strong or weak ratings across locations.

### 7. Profitability Analysis by Product Category

Calculated total profit and revenue for each product category.

**Profit Formula:**

`Total Profit = Total Amount * Profit Margin`

Used `DENSE_RANK()` to rank product categories according to profitability.

**Business Insight:** Identify the most profitable product categories and understand their contribution to overall revenue.

### 8. Most Popular Payment Method by Branch

- Counted transactions for each payment method within every branch.
- Used the `RANK()` window function to identify the preferred payment method.

**Business Insight:** Understand differences in payment preferences across branches.

### 9. Sales Analysis by Time of Day

Categorized transactions into three shifts:

- Morning
- Afternoon
- Evening

Calculated the number of unique invoices for each shift and identified the busiest shift in every branch.

**Business Insight:** Identify peak shopping hours and support better staffing and operational planning.

### 10. Year-over-Year Revenue Analysis

Compared branch revenue between 2022 and 2023.

- Calculated total revenue for each branch in 2022.
- Calculated total revenue for each branch in 2023.
- Identified branches with declining revenue.
- Calculated revenue decrease percentages.
- Ranked branches based on their revenue decline.

**Revenue Decrease Formula:**

`((Last Year Revenue - Current Year Revenue) / Last Year Revenue) * 100`

**Business Insight:** Identify branches experiencing revenue declines and highlight locations that may require further investigation.

## Project Structure

```text
Walmart-Sales-Analysis/
│
├── data/
│   ├── Walmart.csv
│   └── cleaned_data.csv
│
├── notebooks/
│   └── analysis.ipynb
│
├── sql_queries/
│   ├── mysql_queries.sql
│   └── postgresql_queries.sql
│
├── main.py
├── requirements.txt
├── README.md
└── .gitignore
```

## Installation and Setup

### Prerequisites

- Python 3.8+
- MySQL
- PostgreSQL
- Visual Studio Code
- Kaggle account

### Step 1: Clone the Repository

```bash
git clone <your-repository-url>
cd Walmart-Sales-Analysis
```

### Step 2: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 3: Configure Kaggle API

Download your Kaggle API token from your Kaggle account settings and place the `kaggle.json` file in your local `.kaggle` directory.

Keep your API credentials private.

### Step 4: Download the Dataset

```bash
kaggle datasets download -d najir0123/walmart-10k-sales-datasets
```

Extract the dataset into the `data/` directory.

### Step 5: Run the Python Script

```bash
python main.py
```

## Requirements

The project uses the following Python libraries:

```text
pandas
numpy
sqlalchemy
mysql-connector-python
psycopg2-binary
kaggle
jupyter
```

## Results and Key Business Insights

The project provides a structured approach to understanding Walmart's sales performance through Python and SQL analysis.

The analysis focuses on:

- Customer payment preferences.
- Best-performing product categories.
- Highest-rated categories by branch.
- Busiest shopping days.
- Peak shopping periods.
- Revenue and profitability by category.
- Branch-level payment preferences.
- Year-over-year revenue performance.

**Note:** Actual numerical findings and query outputs will be documented here after completing the analysis.

## Future Enhancements

- Develop interactive dashboards using Power BI or Tableau.
- Automate the data ingestion and cleaning pipeline.
- Integrate additional datasets for deeper analysis.
- Implement machine learning models for sales forecasting.
- Create automated business performance reports.

## License

This project is licensed under the MIT License.

## Acknowledgments

- **Dataset:** [Walmart Sales Dataset - Kaggle](https://www.kaggle.com/datasets/najir0123/walmart-10k-sales-datasets)
- **Technologies:** Python, Pandas, NumPy, MySQL, PostgreSQL, and SQLAlchemy.
- **Inspiration:** Retail sales analytics and business intelligence.

---

**If you find this project useful, please consider giving the repository a star!**

**Author:** Your Name

**GitHub:** [Your GitHub Profile](https://github.com/your-username)
