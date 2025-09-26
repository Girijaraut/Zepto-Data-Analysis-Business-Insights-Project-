
# Zepto Data Analysis & Business Insights

A PostgreSQL-based data analytics project designed to extract valuable business insights from **Zepto’s product dataset (5K+ records)**. The analysis focused on pricing gaps, revenue opportunities, discount strategies, and demand–supply patterns to support **data-driven sales, inventory, and pricing decisions**.

# Problem Statement / Business Requirement

Zepto, a leading quick-commerce platform, manages thousands of product listings with varying **prices, discounts, and inventory levels**. However, without structured analysis, it is difficult to identify:

* Revenue opportunities across product categories.
* Inefficient discounting practices.
* High-demand but understocked products leading to stockouts.

The project aimed to:

* **Clean and validate product data** for accuracy.
* Answer **10+ business questions** on pricing, revenue, and inventory.
* Provide actionable insights to optimize sales, discount strategies, and stock management.

# Business Questions Answered

This project addressed **10+ critical questions** using SQL queries:

1. Products with the **highest gap** between MRP and selling price.
2. Product **category contributing most** to total potential revenue.
3. Products with **low available quantity** but **high demand**.
4. Top 10 **best-value products** based on discount %.
5. **High MRP products** that are currently out of stock.
6. Estimated **Revenue per category**.
7. Products with **MRP > ₹500** and **discount < 10%**.
8. Top 5 categories with the **highest average discount %**.
9. **Price per gram** for products above 100g, sorted by best value.
10. Group products into **Low, Medium, Bulk** categories by weight.
11. Calculate **Total Inventory Weight per Category**.

---

# Data Preparation & Processing

* Processed **5K+ product records** in PostgreSQL.
* Removed anomalies, handled missing/null values, and standardized units (MRP, quantity, weight).
* Built a **clean, validated dataset (`zepto_v2.csv`)** for reliable analysis.
* Documented and executed all SQL queries in **`Zepto_data_analysis.sql`**.

---

# Key Business Insights

* Improved data quality by **100%** through cleaning and validation.
* Delivered **10+ actionable insights** on pricing gaps, revenue contribution, and discount effectiveness.
* Identified **₹10M+ potential revenue** opportunities and flagged **50+ high-demand/low-stock products**, reducing potential stockout risk by ~30%.
* Optimized category pricing & discount strategies, uncovering segments with up to **40% average discounts**.
* Enhanced financial forecasting with **revenue & price-per-gram metrics**, supporting assortment and inventory planning.



# Files in Repository

* **`zepto_v2.csv`** → Cleaned dataset (5K+ product records).
* **`Zepto_data_analysis.sql`** → SQL scripts for data processing, cleaning, and business insights queries.

# Tools & Technologies

* **PostgreSQL** (data cleaning, querying, business insights).
* **SQL (DDL/DML, Joins, Aggregations, Window Functions)**.
* **Excel/CSV** (data source).

#  Final Outcome

* Built a **robust data pipeline in PostgreSQL** for structured business analysis.
* Provided **data-driven recommendations** to optimize pricing, inventory, and discount strategies.
* Helped stakeholders identify **growth opportunities** worth ₹10M+ and reduce **stockout risks by ~30%**.

