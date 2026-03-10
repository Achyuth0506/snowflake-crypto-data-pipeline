# Pipeline Architecture

Crypto Market Data
↓
Bronze Layer (Raw Data)
↓
Snowflake Stream (CDC)
↓
MERGE Incremental Pipeline
↓
Silver Layer (Clean Data)
↓
Gold Analytics Layer
↓
Snowflake Task (Automation)
