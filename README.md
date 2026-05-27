# Superstore Retail Sales Performance & Profit Leak Analysis

An end-to-end SQL analytics project targeting over-discounting business vulnerabilities, tracking cross-category inventory dynamics, and identifying pricing optimization strategies within a 9,994-record commercial retail dataset.

---

## 🚀 Key Business Insights Uncovered
*   **The Regional Profit Leak:** The **Central region** brings in significant top-line revenue (₹4.97L) but realizes a poor 8% profit margin due to hyper-aggressive discounting (averaging 23.85%, more than double the West region's baseline).
*   **₹33,844 Profit Recovery Solution:** A structural pricing simulation shows that correcting the Central region’s markdown policy to match West-level standards recovers **₹33,844 in pure profit** without customer churn risk.
*   **The "Vanity Metric" Revenue Trap:** The **Tables** sub-category brings in massive sales volume but represents the absolute worst financial drain, hiding toxic underlying operational costs and over-discounting practices.

---

## 🛠️ Tech Stack & Advanced SQL Concepts Used
*   **Database Engine:** MySQL Server 8.0 & MySQL Workbench
*   **Advanced Analytics Frameworks:**
    *   Common Table Expressions (CTEs)
    *   Window Functions (`ROW_NUMBER()` with `PARTITION BY`)
    *   Conditional Filtering (`HAVING` with Aggregate Clauses)
    *   Financial Simulation Logic

---

## 📂 Project Structure
*   `superstore_sales_analysis.sql` - Complete, production-ready clean analysis script.
*   `Sample - Superstore.csv` - Raw structured underlying retail transactional data file.

---

## 📊 How to Run This Project Locally
1. Run the `CREATE TABLE` setup query inside your local schema workspace.
2. Initialize the **Table Data Import Wizard** in Workbench and point it to the unzipped source dataset.
3. Open and run `superstore_sales_analysis.sql` to execute the full business diagnostic.
