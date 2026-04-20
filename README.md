#  AWS + Snowflake + dbt Data Pipeline Project

##  Overview
This project demonstrates an end-to-end data engineering pipeline built using **AWS S3, Snowflake, and dbt**.  
The pipeline ingests raw data from S3, processes it through layered transformations, and produces analytics-ready tables.

---

##  Architecture

S3 → Snowflake (Staging) → Bronze → Silver → Gold

---

##  Tech Stack

- **Cloud Storage:** AWS S3  
- **Data Warehouse:** Snowflake  
- **Transformation Tool:** dbt (Data Build Tool)  
- **Language:** SQL + Jinja  
- **Version Control:** Git & GitHub  

---

##  Data Pipeline Flow

### 1️ Staging Layer
- Raw CSV data loaded from S3 into Snowflake
- Tables: `bookings`, `hosts`, `listings`

---

### 2️ Bronze Layer (Raw Transformation)
- Direct ingestion from staging
- Minimal transformation
- Preserves raw data structure

---

### 3️ Silver Layer (Data Cleaning)
- Handles null values using `COALESCE`
- Standardizes data formats
- Removes inconsistencies
- Prepares data for analytics

---

### 4️ Gold Layer (Business Logic)
- Joins multiple datasets
- Creates analytics-ready table (OBT - One Big Table)
- Used for reporting and dashboards

---

##  Key Models

| Layer   | Model Name          | Description |
|--------|--------------------|------------|
| Bronze | bronze_bookings    | Raw bookings data |
| Bronze | bronze_hosts       | Raw hosts data |
| Bronze | bronze_listings    | Raw listings data |
| Silver | silver_bookings    | Cleaned bookings |
| Silver | silver_hosts       | Cleaned hosts |
| Silver | silver_listings    | Cleaned listings |
| Gold   | obt                | Final joined dataset |

---

##  Data Quality

- Implemented dbt tests:
  - `not_null`
  - `unique`
- Ensures reliable and accurate data

---

##  How to Run

```bash
# Install dependencies
dbt deps

# Run models
dbt run

# Run tests
dbt test


## Use Cases
- Business reporting
- Data analytics dashboards
- KPI tracking

## Key Learnings
- Built scalable data pipeline using modern data stack
- Learned dbt modeling and dependency management using ref()
- Implemented layered architecture (Bronze → Silver → Gold)
- Worked with real-world data cleaning scenarios

          ┌────────────┐
          │   AWS S3   │
          │ (CSV Data) │
          └─────┬──────┘
                │
                ▼
      ┌──────────────────┐
      │   Snowflake      │
      │   (Staging)      │
      └─────┬────────────┘
            │
            ▼
      ┌────────────┐
      │  Bronze    │
      │ Raw Tables │
      └─────┬──────┘
            │
            ▼
      ┌────────────┐
      │  Silver    │
      │ Clean Data │
      └─────┬──────┘
            │
            ▼
      ┌────────────┐
      │   Gold     │
      │ OBT Table  │
      └────────────┘