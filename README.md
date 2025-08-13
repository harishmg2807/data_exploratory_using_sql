# data_analysis_new
# 📊 Layoffs Data Cleaning & Analysis (MySQL)

## 📌 Overview
This project demonstrates **end-to-end data cleaning and analysis** using MySQL on a dataset containing global layoff records.  
The goal is to:
1. **Clean** the dataset (remove duplicates, standardize values, handle nulls, drop unused columns).
2. **Store** both raw and cleaned versions of the dataset.
3. **Perform analysis** to identify trends and insights.

---

## 🗂 Dataset Structure
| Column Name             | Description |
|------------------------|-------------|
| company                | Name of the company |
| location               | City or region |
| industry               | Industry type |
| total_laid_off         | Number of employees laid off |
| percentage_laid_off    | Layoffs as a percentage of the workforce |
| date                   | Date of the layoff |
| stage                  | Funding/operational stage |
| country                | Country of the company |
| funds_raised_millions  | Funds raised in millions |

---

## 🛠 Data Cleaning Steps
### **1. Create Backup**
- Created a staging table `layoffs_stagging` to store raw data safely.

### **2. Remove Duplicates**
- Used `ROW_NUMBER()` with `PARTITION BY` to detect duplicates.
- Stored unique records in `layoffs_stagging2`.

### **3. Standardize Data**
- Trimmed spaces from text fields (`TRIM()`).
- Standardized industry names (`Crypto` for all crypto-related entries).
- Fixed country naming (`United States` for variations).

### **4. Convert Dates**
- Changed date format using `STR_TO_DATE()` and set column type to `DATE`.

### **5. Handle Null Values**
- Replaced blank industry fields with `NULL`.
- Populated missing industries using company name matches.
- Removed rows where both `total_laid_off` and `percentage_laid_off` were `NULL`.

### **6. Drop Unnecessary Columns**
- Removed helper columns like `row_num` after deduplication.

---

## 📊 Analysis Performed
1. **Maximum layoffs** (total and percentage).
2. **Companies with 100% layoffs** ordered by size.
3. **Total layoffs per company**.
4. **Total layoffs per industry**.
5. **Total layoffs per country**.
6. **Year-wise layoffs trends**.
7. **Top companies per year** using `DENSE_RANK()`.

---

## 🛠 SQL Concepts Used
- Window functions: `ROW_NUMBER()`, `DENSE_RANK()`
- `PARTITION BY` for grouping
- String functions: `TRIM()`, `LIKE`
- Date conversion: `STR_TO_DATE()`
- Aggregations: `SUM()`, `MAX()`, `MIN()`
- `GROUP BY`, `ORDER BY` for summarization
- `UPDATE` with `JOIN` for filling null values
- `DELETE` for removing invalid data

---
