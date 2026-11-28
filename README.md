# End-to-End Retail Customer Shopping Behavior Analytics

An end-to-end data analytics portfolio project simulating a real-world corporate workflow—from raw data ingestion and programmatic cleaning in **Python**, to relational business querying in **MySQL**, and executive dashboarding in **Power BI**.

## 📊 Executive Dashboard Preview

<img width="607" height="337" alt="dashboard (2)" src="https://github.com/user-attachments/assets/c1f21a57-96b6-493a-8549-0808c092baf5" />


## 🛠️ Tech Stack & Pipeline Architecture
1. **Data Cleaning & Feature Engineering (Python):** `Pandas`, `SQLAlchemy`, `PyMySQL` (Jupyter Notebook)
2. **Database & Business Analysis (SQL):** `MySQL` (CTEs, Window Functions, Subqueries, Aggregations)
3. **Data Visualization & Reporting:** `Microsoft Power BI Desktop` (DAX Measures, KPI Cards, Interactive Slicers)

## 🔍 Project Workflow
* **Phase 1 — Python ETL & Preparation:** Handled missing `review_rating` values using category-specific medians, standardized schema headers to `snake_case`, engineered `age_group` quantiles and `purchase_frequency_days` numeric features, removed redundant columns, and loaded the cleaned 3,900-row table directly into MySQL.
* **Phase 2 — MySQL Business Querying:** Executed 13+ business queries to analyze customer loyalty segments (`New`, `Returning`, `Loyal`), discount dependency, product ratings, and regional revenue performance.
* **Phase 3 — Power BI Dashboarding:** Connected Power BI directly to the `customer_behavior` MySQL database to build an interactive executive report tracking **3.9K total customers**, **$59.76 average order value**, and **3.75 average review rating**.

## 💡 Key Analytical Insights & Recommendations
* **Subscription Conversion Opportunity:** Over **2,500 repeat buyers** (customers with >5 previous purchases) are currently non-subscribers. Targeted membership perks (such as free Express Shipping) represent a major recurring revenue opportunity.
* **Shipping & Spend Correlation:** Express Shipping customers spend more per transaction (**$60.48**) than Standard Shipping customers (**$58.46**).
* **Demographic & Regional Leaders:** **Young Adults** drive the highest revenue across age groups, while **Montana ($5,784)**, **Illinois ($5,617)**, and **California ($5,605)** lead all states in total sales.

## 📂 Repository Contents
* `customer_behavior_data_cleaning.ipynb` — Python EDA, cleaning, feature engineering, and MySQL ingestion script.
* `customer_behavior_analysis.sql` — Business analysis queries and custom regional/seasonal SQL explorations.
* `customer_behavior_dashboard.pbix` — Interactive Power BI dashboard file.
* `Retail_Customer_Behavior_Project_Report.pdf` — Formal project documentation and executive presentation.

