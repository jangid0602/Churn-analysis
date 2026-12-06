# Telecom Churn Analysis


## Problem Statement & Agenda

This project builds an end-to-end ETL pipeline in **SQL Server** and an interactive **Power BI** dashboard to utilize telecom customer data and achieve the following goals:

1. **Multi-Level Customer Analysis:** Analyze customer data across four key dimensions:
   - **a. Demographics** (e.g., age, gender, family/dependents)
   - **b. Geographic** (e.g., region, city, state)
   - **c. Payment & Account Info** (e.g., tenure, contract type, payment method, monthly/total charges)
   - **d. Services** (e.g., internet, phone, streaming, security/add-on services)
2. **Churner Profiling & Marketing Opportunities:** Study the characteristics of churning customers to identify high-risk segments and target areas for retention and marketing campaigns.
3. **Future Churn Prediction:** Identify a method/approach to predict customers likely to churn in the future so proactive retention actions can be taken.

### Key Metrics Tracked
- **Total Customers**
- **Total Churn & Churn Rate**
- **New Joiners**

---

### ETL Process & Architecture

Our framework uses the following components:
- **Source File (CSV):** Raw telecom customer dataset stored in CSV format.
- **SQL Server Management Studio (SSMS):** Used SSMS's built-in **Import Wizard** to load and stage the raw data into SQL Server.
- **SQL Server Database:** Hosts the loaded tables, data-cleaning transformations, and analytical **views** used for reporting.
- **Power BI Desktop / Service:** Connects to the SQL Server database/views to build interactive visuals and DAX metrics.

### Steps Followed

- **Step 1 : Source Preparation** — Verify the raw telecom CSV dataset (columns, data types, delimiters, and expected records) before ingestion.
- **Step 2 : Data Ingestion via SSMS** — Open SQL Server Management Studio (SSMS), connect to the SQL Server instance, and use the **Import Wizard** to import the CSV file into a database table.
- **Step 3 : Data Quality & Null Handling (ETL)** — Inspect the imported table in SQL Server for null values, blank strings, invalid entries, and duplicates; clean/handle nulls and standardize fields so the data is reliable for analysis.
- **Step 4 : Create SQL Views & Tables** — Create structured analytical **views** (and/or curated tables) in SQL Server to organize metrics across demographic, geographic, payment/account, and service dimensions.
- **Step 5 : Load Data into Power BI** — Connect Power BI Desktop to the SQL Server database/views and verify relationships and data types in the model.
- **Step 6 : Create DAX Measures & KPIs** — Write DAX measures in Power BI to calculate core metrics including **Total Customers**, **Total Churn**, **Churn Rate**, and **New Joiners**, along with breakdown KPIs.
- **Step 7 : Build & Publish Dashboard** — Design report pages covering demographic, geographic, payment/account, and service breakdowns, churner profiles, and churn-risk insights, then publish to Power BI Service.



# Report Snapshot (Power BI Desktop)

![Report Snapshot](C:\Users\User\OneDrive\Desktop\Telecom churn analysis\Churn Analysis Overview.png)
