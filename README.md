# Car Sales Database & Business Intelligence Analysis

## 📊 Project Overview
This project demonstrates **full-stack data skills**: from **database engineering** (SQL) to **business intelligence analysis** (Python). It involves designing a normalized relational database from a raw CSV file, populating it with an automated ETL pipeline, and performing analytical queries to extract market insights about car sales.

## 🛠️ Technologies Used
- **Database:** SQLite
- **Languages:** SQL, Python
- **Libraries:** Pandas, Matplotlib
- **Tools:** Git, Jupyter Notebook
- **Automation:** Shell scripting (Bash/Batch)

## 📁 Project Structure

car-sales-database/
├── car_sales_data.csv # Raw dataset
├── schema.sql # Database schema & indexes
├── queries.sql # Data population & analytical queries
├── setup_database.sh # macOS/Linux setup script
├── setup_database.bat # Windows setup script
├── car_sales_analysis.ipynb # Jupyter Notebook with full analysis
├── erDiagram.png  # Entity-Relationship diagram
├── sales.db # Generated SQLite database (after setup)
└── README.md # This file



## 🗄️ Database Schema
![ER Diagram](erDiagrame.png)
*Entity-Relationship diagram showing the normalized table structure.*


## 🚀 Quick Start

### Prerequisites
- **SQLite3** installed on your system.
- **Python 3** with pandas & matplotlib (for the notebook).
- A terminal (macOS/Linux) or Command Prompt (Windows).

### Automated Setup
Choose the script for your operating system:

**macOS / Linux:**
```bash
bash setup_database.sh
```
###  Windows:
Double-click `setup_database.bat` or run it in Command Prompt.

The script will:
1.  Create (or reset) the `cars_database.db` file.
2.  Import the CSV data into a temporary table.
3.  Run the schema to create normalized tables.
4.  Execute all SQL queries to populate tables and run analyses.

## 📈 Analysis & Insights
The core analysis is performed in the Jupyter Notebook `car_sales_analysis.ipynb`. It answers three key business questions:

1.  **Price Analysis by Manufacturer:** Which brands have the highest average price? (Porsche leads, followed by BMW)
2.  **Price Depreciation Trend:** How does the average price change with the car's age? (Clear downward trend visualized)
3.  **Fuel Type Economics:** What is the market share and average price of different fuel types? (Petrol dominates in volume, but electric/hybrid commands a price premium)

Each analysis combines **SQL queries** for data extraction with **Python visualizations (Matplotlib)** for clear communication.

## 🔍 Key SQL Features Demonstrated
- **Database Normalization:** Split data into `manufacturers`, `models`, `fuel_types`, and `cars` tables.
- **Indexing:** Strategic indexes on `year_manufactured`, `price`, `fuel_type_id` for query optimization.
- **Complex Joins:** Multi-table joins to reconstruct business entities.
- **Aggregate Analytics:** `GROUP BY`, `AVG`, `MIN`, `MAX`, `COUNT` with `HAVING` clauses.

## 📄 File Descriptions
- **`schema.sql`:** Defines the table structures, relationships, and performance indexes.
- **`queries.sql`:** Contains two sections: (1) ETL INSERT statements to populate tables, (2) Analytical SELECT queries for business intelligence.
- **`car_sales_analysis.ipynb`:** The main analysis notebook. Runs the analytical queries and creates visualizations.
- **`setup_database.sh` / `.bat`:** Fully automated setup scripts. Handle database creation, data import, and SQL execution.

## 🎯 Learning Outcomes
Through this project, I practiced:
- Translating a raw CSV into a **3rd Normal Form (3NF)** relational schema.
- Writing **production-like ETL SQL** to clean and structure data.
- Using **SQLite** for lightweight, file-based database management.
- Performing **exploratory data analysis (EDA)** with SQL and Python.
- **Automating** the entire setup process with shell scripts for reproducibility.

## 📬 Contact
- **Author:** Mohamed Anis Madi
- **LinkedIn:** [linkedin.com/in/mohamedanismadi](https://linkedin.com/in/mohamedanismadi)
- **GitHub:** [github.com/madianis](https://github.com/madianis)

