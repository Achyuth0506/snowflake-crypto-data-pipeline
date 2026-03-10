# Snowflake Crypto Data Pipeline

## 📌 Overview

This project demonstrates a modern data engineering pipeline built on Snowflake using a **medallion architecture (Bronze → Silver → Gold)**.
It processes crypto market data, performs incremental updates with **Streams and MERGE**, and automates the pipeline using **Snowflake Tasks**.

## 🏗 Architecture

Data Source → Bronze (Raw Data) → Stream (CDC) → MERGE → Silver (Clean Data) → Gold (Analytics) → Automated Task

## ⚙️ Tech Stack

* Snowflake
* SQL
* Snowflake Streams
* Snowflake Tasks
* Git & GitHub
* VS Code

## 📂 Project Structure

snowflake-crypto-data-pipeline
├── sql/
│   ├── 01_setup_environment.sql
│   ├── 02_create_bronze_tables.sql
│   ├── 03_create_stream.sql
│   ├── 04_merge_pipeline.sql
│   ├── 05_create_silver_tables.sql
│   ├── 06_create_gold_tables.sql
│   └── 07_create_task.sql
├── analytics/
├── data_quality/
└── architecture/

## 🚀 Pipeline Features

* Medallion Architecture (Bronze / Silver / Gold)
* Incremental processing with MERGE
* Change Data Capture using Streams
* Automated pipeline using Snowflake Tasks
* Analytics-ready tables

## 📊 Example Analytics Query

```sql
SELECT
symbol,
AVG(current_price) AS avg_price,
SUM(total_volume) AS total_volume
FROM gold.crypto_market_analytics
GROUP BY symbol
ORDER BY total_volume DESC;
```

## 🎯 Skills Demonstrated

* Data Warehouse Design
* Incremental Data Pipelines
* Snowflake Performance Optimization
* Automated Data Engineering Workflows
