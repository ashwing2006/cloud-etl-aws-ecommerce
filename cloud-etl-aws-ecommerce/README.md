# 🛒 End-to-End Cloud ETL Pipeline using AWS (E-commerce Example)

## 📌 Project Overview
This project demonstrates a complete Cloud ETL pipeline built using AWS services.

We started with a small e-commerce sales CSV file (5 sample orders) and transformed it into analytics-ready data using Amazon S3, AWS Glue (Spark), and Amazon Athena.

---

## 🧱 Problem Statement
Raw e-commerce order data stored as CSV cannot be directly used for analytics or reporting.  
We need a pipeline to clean, transform, and optimize this data for business insights.

---

## 🏗 Architecture Flow

CSV File (Raw Orders)  
→ Amazon S3 (Raw Data Lake)  
→ Amazon Athena (External Table for SQL Queries)  
→ AWS Glue (Spark ETL Transformation)  
→ Amazon S3 (Processed Parquet Data)

---

## 📂 Dataset Used (Sample 5 Orders)

| order_id | customer | product | price | qty | city |
|----------|----------|---------|-------|-----|------|
| 1001 | Ravi | Mobile | 15000 | 1 | Chennai |
| 1002 | Anu | Laptop | 55000 | 1 | Bangalore |
| 1003 | Karthik | Headphones | 2000 | 2 | Hyderabad |
| 1004 | Priya | Mobile | 14000 | 1 | Chennai |
| 1005 | Suresh | Smartwatch | 5000 | 1 | Coimbatore |

---

## ⚙️ Steps Performed

### 1️⃣ Data Ingestion
- Uploaded raw CSV file into Amazon S3 (`raw` bucket)

### 2️⃣ Schema C
