# Zepto-inventory-SQL-project
MySQL project analyzing Zepto’s inventory data with queries for data cleaning, stock analysis, revenue calculation, and business insights.

# Zepto Inventory SQL Project

## 📌 Overview
This MySQL project analyzes Zepto's inventory dataset to uncover key business insights.  
It demonstrates SQL skills in **data cleaning, exploration, transformation, and reporting**.  
The queries address common business questions like stock status, revenue potential, and product value comparisons.

---

## 📂 Project Features
- **Data Exploration**
  - Count total rows and preview sample data.
  - Identify null values across columns.
  - List distinct product categories.

- **Data Cleaning**
  - Remove products with zero pricing.
  - Convert prices from paise to rupees.
  - Identify duplicate product names.

- **Business Insights**
  1. **Top 10 best-value products** based on discount percentage.
  2. **High MRP products** that are out of stock.
  3. **Estimated revenue** per category.
  4. Products with **high MRP but low discount**.
  5. **Top 5 categories** with highest average discount.
  6. **Price per gram** analysis for products over 100g.
  7. Categorize products by weight: Low, Medium, Bulk.
  8. Calculate **total inventory weight** per category.

---
   USE zepto_project;

