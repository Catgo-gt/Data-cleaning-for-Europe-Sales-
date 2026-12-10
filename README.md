# Data-Cleaning-for-Europe-Sales

## Overview
This repository contains the raw and cleaned versions of a European regional sales dataset covering **1,330 order transactions** across **48 European countries** from **January 1, 2010 to July 23, 2017**. The dataset has been validated, standardized, and enriched with calculated revenue, fulfillment lead time, and readable order priority labels for business intelligence and sales performance analysis.

## Repository Files
- [data-raw_2.xlsx](data-raw_2.xlsx) — Raw European regional sales dataset (1,330 order transactions across 48 European countries, Jan 1, 2010 – Jul 23, 2017)
- [data-cleaned_2.xlsx](data-cleaned_2.xlsx) — Cleaned and standardized sales dataset with calculated revenue, fulfillment lead time, and order priority labels
- [clean_europe_sales.m](clean_europe_sales.m) — Power Query M script containing the data-cleaning and transformation steps
- `README.md` — Project overview and documentation

## Data Cleaning & Transformation Summary
1. **Data Quality & Integrity Verification:**
   * Verified **0 missing/null values** across all columns.
   * Confirmed **0 duplicate records** (`1,330` unique `Order ID` entries preserved).
   * Standardized data types for dates (`Order Date`, `Ship Date`), integers (`Order ID`, `Units Sold`, `Lead Time Days`), and currency/decimal metrics (`Unit Price`, `Total Revenue`).
2. **Feature Engineering (3 New Columns Added):**
   * `Total Revenue`: Calculated gross order revenue as `Units Sold × Unit Price`.
   * `Lead Time Days`: Calculated order fulfillment duration in days (`Ship Date - Order Date`).
   * `Order Priority Label`: Mapped single-letter priority codes into full descriptive labels (`C` → `Critical`, `H` → `High`, `M` → `Medium`, `L` → `Low`).

## Data Dictionary (`Cleaned Data` Sheet)

| Column Name | Data Type | Description | Example |
| :--- | :--- | :--- | :--- |
| `Region` | Text | Geographic sales region (`Europe`) | `Europe` |
| `Country` | Text | European country where the order was placed (48 countries) | `Czech Republic` |
| `Item Type` | Text | Product category (12 categories, e.g., Beverages, Cereal, Meat) | `Beverages` |
| `Sales Channel` | Text | Order channel (`Online` or `Offline`) | `Offline` |
| `Order Priority` | Text | Single-character order priority code (`C`, `H`, `M`, `L`) | `C` |
| `Order Date` | Date | Date the customer placed the order (`YYYY-MM-DD`) | `2011-09-12` |
| `Order ID` | Integer | Unique 9-digit transaction identifier | `478051030` |
| `Ship Date` | Date | Date the order was shipped (`YYYY-MM-DD`) | `2011-09-29` |
| `Units Sold` | Integer | Quantity of units ordered | `4778` |
| `Unit Price` | Decimal | Price per unit | `47.45` |
| `Total Revenue` | Decimal | *(Engineered)* Total order revenue (`Units Sold * Unit Price`) | `226716.10` |
| `Lead Time Days` | Integer | *(Engineered)* Days elapsed between `Order Date` and `Ship Date` | `17` |
| `Order Priority Label` | Text | *(Engineered)* Full descriptive priority level (`Critical`, `High`, `Medium`, `Low`) | `Critical` |

## Key Dataset Metrics
* **Total Transactions:** 1,330 orders across 48 countries and 12 product categories
* **Order Date Range:** January 1, 2010 – July 23, 2017
* **Units Sold:** Range of `2` to `9,999` units per order (Average: `4,949.11` units)
* **Total Revenue:** Range of `$503.82` to `$6,672,675.95` per order (Average: `$1,280,919.10`)
* **Fulfillment Lead Time:** Range of `0` to `50` days (Average: `24.78` days)

## Tools Used
* Microsoft Excel / Power Query
