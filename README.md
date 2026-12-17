# 📊 SQL Data Warehouse Project | End-to-End Data Engineering

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Data Engineering](https://img.shields.io/badge/Data%20Engineering-0A66C2?style=for-the-badge)
![ETL](https://img.shields.io/badge/ETL%20Pipeline-FF9800?style=for-the-badge)
![Architecture](https://img.shields.io/badge/Medallion%20Architecture-Gold?style=for-the-badge)

## 📌 Project Overview

This project demonstrates the design and implementation of an end-to-end **Data Warehouse using Microsoft SQL Server**. The primary objective is to transform raw data from multiple source systems into a structured, clean, and analytics-ready data warehouse that supports business intelligence and informed decision-making.

The project integrates data from two different business systems:

- **CRM (Customer Relationship Management):** Contains customer information, product details, and sales transactions.
- **ERP (Enterprise Resource Planning):** Contains additional customer, location, and product-related information.

Using SQL Server and T-SQL, data is extracted, transformed, cleaned, integrated, and organized into a centralized data warehouse following the **Medallion Architecture (Bronze, Silver, and Gold layers)**.

The final output is a business-ready dimensional data model based on a Star Schema, designed to support analytical queries and reporting.

## 🎯 Project Objectives

- Design and build a modern data warehouse using SQL Server.
- Integrate data from multiple source systems (CRM and ERP).
- Develop an end-to-end ETL pipeline using SQL.
- Implement the Bronze, Silver, and Gold data architecture.
- Perform data cleaning, standardization, and transformation.
- Apply data quality checks to ensure data accuracy and consistency.
- Build fact and dimension tables using dimensional modeling.
- Develop business-oriented SQL queries to analyze customer behavior, product performance, and sales trends.

## 🏗️ Data Architecture

The project follows the **Medallion Architecture**, which organizes data into three progressive layers.

### 1. 🥉 Bronze Layer – Raw Data

The Bronze Layer serves as the initial landing zone for source data.

- Loads raw data from CRM and ERP CSV files into SQL Server.
- Preserves the original source data without major transformations.
- Maintains the raw structure for traceability and further processing.
- Uses SQL stored procedures to manage data ingestion.

### 2. 🥈 Silver Layer – Cleansed & Transformed Data

The Silver Layer focuses on improving data quality and preparing data for integration.

- Handles missing, duplicate, and inconsistent records.
- Performs data cleansing and standardization.
- Applies appropriate data types and formatting.
- Resolves inconsistencies across CRM and ERP systems.
- Integrates related datasets into a consistent structure.
- Uses SQL transformations and stored procedures.

### 3. 🥇 Gold Layer – Business-Ready Data

The Gold Layer contains structured data optimized for analytical queries and reporting.

- Implements dimensional data modeling.
- Creates fact and dimension tables.
- Organizes data using a Star Schema.
- Provides a simplified structure for business analysis.
- Supports customer, product, and sales performance analysis.

## 🔄 ETL Pipeline

The project implements an ETL (Extract, Transform, Load) process to move data from source systems into the final analytical warehouse.

**ETL Workflow:**

1. **Extract:** Collect raw datasets from CRM and ERP source files.
2. **Load:** Import raw data into the Bronze Layer.
3. **Transform:** Clean, standardize, and integrate data in the Silver Layer.
4. **Model:** Create fact and dimension tables in the Gold Layer.
5. **Validate:** Perform data quality checks to verify the reliability of the data.

## 🛠️ Technologies & Tools Used

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Database management and data warehouse development |
| SQL / T-SQL | Data extraction, transformation, and querying |
| SQL Server Management Studio (SSMS) | Database development and execution |
| Stored Procedures | Automating ETL operations |
| Git & GitHub | Version control and project management |
| Draw.io | Data architecture and data model visualization |
| Notion | Project planning and task tracking |
| CSV Files | Source datasets from CRM and ERP |

## 📂 Project Structure

```text
sql-data-warehouse-project/
│
├── 00_setup/
│   └── Database setup and installation guides
│
├── 01_datasets/
│   ├── source_crm/
│   │   └── CRM source CSV files
│   │
│   └── source_erp/
│       └── ERP source CSV files
│
├── 02_docs/
│   ├── Project requirements
│   ├── Data architecture diagrams
│   ├── Data flow documentation
│   └── Data model documentation
│
├── 03_scripts/
│   ├── init_database.sql
│   │
│   ├── bronze/
│   │   ├── ddl_bronze.sql
│   │   └── proc_load_bronze.sql
│   │
│   ├── silver/
│   │   ├── ddl_silver.sql
│   │   └── proc_load_silver.sql
│   │
│   └── gold/
│       └── ddl_gold.sql
│
└── 04_tests/
    ├── quality_checks_silver.sql
    └── quality_checks_gold.sql
```

## 📐 Data Modeling

The Gold Layer follows a **Star Schema** dimensional modeling approach.

It consists of:

**Dimension Tables**
- `dim_customers` – Stores customer-related attributes.
- `dim_products` – Stores product-related attributes.

**Fact Table**
- `fact_sales` – Stores sales transactions and measurable business metrics.

This structure makes analytical queries easier to write and improves the organization of business data for reporting.

## 📚 Key Learnings & Skills Gained

Working on this project helped me understand how data engineering concepts are applied in a real-world data warehouse environment.

### SQL & Database Development
- Strengthened my understanding of SQL and advanced T-SQL.
- Worked with DDL and DML operations.
- Practiced joins, aggregations, CTEs, and subqueries.
- Created and managed database schemas and tables.
- Developed reusable stored procedures.

### Data Engineering & ETL
- Understood the complete ETL workflow.
- Learned how to ingest data from multiple source systems.
- Implemented multi-layer data processing using Medallion Architecture.
- Practiced data cleaning, transformation, and integration.
- Understood how raw data becomes analytics-ready information.

### Data Quality & Validation
- Identified and handled duplicate records.
- Worked with missing and inconsistent values.
- Applied data standardization techniques.
- Performed validation checks to ensure data accuracy and consistency.

### Data Modeling & Analytics
- Understood the difference between fact and dimension tables.
- Learned Star Schema dimensional modeling.
- Explored the differences between Star Schema and Snowflake Schema.
- Developed a better understanding of analytical data structures.
- Connected technical data modeling with business reporting requirements.

### Project Management & Documentation
- Organized project tasks and milestones using Notion.
- Documented architecture, data flows, and project requirements.
- Used Git and GitHub for version control.
- Learned the importance of structured and maintainable project development.

## 📊 Business Use Cases

The final data warehouse provides a foundation for analyzing different business areas:

- **Customer Analysis:** Understand customer behavior and purchasing patterns.
- **Product Analysis:** Evaluate product performance and sales contribution.
- **Sales Analysis:** Explore sales trends and transaction metrics.
- **Business Reporting:** Prepare structured datasets for dashboards and business intelligence tools.

## 🚀 How to Run the Project

1. Install Microsoft SQL Server and SQL Server Management Studio (SSMS).
2. Clone or download this repository.
3. Review the setup instructions in the `00_setup` folder.
4. Execute `init_database.sql` to initialize the database and schemas.
5. Configure the source dataset paths if required.
6. Execute the Bronze Layer scripts to load raw data.
7. Execute the Silver Layer scripts to clean and transform the data.
8. Execute the Gold Layer scripts to create analytical tables.
9. Run the SQL quality checks to validate the final datasets.

## 🎓 Project Outcome

Through this project, I gained practical exposure to the complete data warehousing lifecycle, from understanding business requirements and designing data architecture to building ETL pipelines, transforming raw datasets, and developing analytical data models.

It strengthened my foundation in **SQL, T-SQL, Data Engineering, ETL Development, Data Cleaning, and Dimensional Modeling**.

This project represents an important step in my journey toward becoming a Data Analyst / Data Engineer, providing hands-on experience with the concepts and workflows used in modern data warehousing.

## 🙏 Acknowledgements

This project was developed as a learning project inspired by the SQL Data Warehouse Project by **Data With Baraa**.

Special thanks to Baraa for providing the learning resources, project structure, and practical guidance.

- Original Repository: https://github.com/DataWithBaraa/sql-data-warehouse-project
- Project Planning: [My Data Warehouse Project Plan](https://app.notion.com/p/DATA-WAREHOUSE-PROJECT-PLAN-4357cffd332280b5bf5bea7318e49311?source=copy_link)

---

⭐ **If you find this project useful, feel free to explore the repository and share your feedback!**

**Built with SQL Server | T-SQL | Data Engineering | Data Warehousing**
