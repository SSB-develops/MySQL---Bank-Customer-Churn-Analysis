# 📊 Bank Customer Churn Analysis (SQL Project)

---

## 📌 Project Overview

This project analyzes a **Bank Customer Churn dataset** to identify:

- Why customers leave the bank  
- Which customer segments are high-risk  
- Revenue loss due to churn  
- Key factors influencing churn behavior  

The objective is to apply **SQL for business-driven analysis**.

---

## 🗂 Dataset Information

- Dataset: Bank Customer Churn Modelling  
- Rows: ~10K
- Columns: 12
- Target Column: `Exited`  
  - `1` = Churned  
  - `0` = Retained  

---

## 🧹 Data Cleaning Steps

✔ Checked for NULL values  
✔ Checked duplicate Customer IDs  
✔ Validated age range (18–100)  
✔ Verified credit score range  
✔ Checked negative balances  
✔ Ensured correct data types  

---

## 📊 Analysis Performed

### 🟢 Basic Analysis
- Total number of customers  
- Overall churn rate  
- Customer distribution by geography  
- Active vs Non-active customers  
- Gender distribution  

---

### 🟡 Intermediate Analysis
- Churn rate by geography  
- Churn rate by gender  
- Age group segmentation  
- Tenure vs churn behavior  
- Product count impact on churn  
- Active member vs churn comparison  
- Credit card ownership impact  

---

### 🔴 Advanced Analysis
- Revenue loss due to churn  
- High-risk customer identification  
- Risk segmentation using CASE statements  
- Top customers causing revenue loss  
- Tenure group churn trend  
- Window function ranking (Balance Rank)  
- Multi-dimensional churn segmentation  

---

## 📈 Key Insights

- Customers with **low credit scores** show higher churn probability.  
- **Inactive members** are significantly more likely to churn.  
- Customers with **fewer products (1–2)** tend to churn more.  
- Certain **geographies show higher churn concentration**, indicating potential service or competition issues.  
- High-balance churned customers contribute to major **revenue loss risk**.   

---

## 🛠 SQL Concepts Used

- GROUP BY & Aggregations  
- CASE WHEN (Segmentation)  
- Subqueries  
- Window Functions (RANK)  
- Conditional Filtering  
- Percentage Calculations  
- Multi-level Segmentation  

---

## 💼 Business Impact

This analysis helps the bank:

- Identify high-risk customer segments  
- Reduce churn through targeted retention strategies  
- Protect high-value customers  
- Improve customer engagement  
- Understand behavioral patterns  

---
