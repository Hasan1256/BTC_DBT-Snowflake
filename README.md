# 📊 Bitcoin Analytics Pipeline — Snowflake + dbt

## Overview
This project implements an **analytics engineering pipeline** on **Snowflake** using **dbt** to transform raw Bitcoin blockchain data into **governed, tested analytical models**. The pipeline focuses on **incremental ingestion**, **JSON processing**, **Python-based transformations**, and **data quality enforcement** to identify **high-value (“whale”) Bitcoin transactions** and convert them into USD metrics.

---

## Tech Stack
- **Data Warehouse:** Snowflake  
- **Transformation Layer:** dbt (SQL + Python models)  
- **Version Control:** Git  
- **CI/CD:** Git-based dbt workflows  
- **Languages:** SQL, Python (pandas, simplejson)

---


---

## Source Layer
- **Source Table:** `btc.btc`
- **Event Time:** `BLOCK_TIMESTAMP`
- **Freshness Rules:**
  - Warning after 1 hour
  - Error after 3 hours
- Ensures near-real-time awareness of data delays

---

## Staging Layer

### `stg_btc`
- Incremental dbt model using **merge strategy**
- Primary key: `HASH_KEY`
- Loads only new data using `is_incremental()`
- Designed for high-volume blockchain ingestion

### `stg_btc_outputs`
- SQL-based transformation
- Uses `LATERAL FLATTEN` to explode nested JSON `outputs`
- Extracts output addresses and transaction values

### `staging_btc_transactions`
- Ephemeral model
- Filters out coinbase transactions
- Avoids unnecessary storage and improves performance

### `stg_btc_output_py`
- dbt **Python model**
- Uses `pandas` and `simplejson`
- Handles complex JSON normalization not easily expressed in SQL
- Demonstrates hybrid SQL + Python analytics engineering

---

## Mart Layer

### `whale_alert`
- Identifies high-value Bitcoin transactions (`output_value > 10 BTC`)
- Aggregates:
  - Total BTC sent per address
  - Transaction count
- Converts BTC to USD using a reusable dbt macro
- Optimized for analytical consumption

---

## dbt Features Used
- Incremental models with merge strategy  
- Ephemeral models for performance optimization  
- Python models inside dbt  
- Seeds for reference data (`btc_usd_max`)  
- Custom macros for reusable logic  
- Generic and custom tests  
- Source freshness checks  

---

## Data Quality & Governance
- **Primary key enforcement** on incremental models
- **Generic tests:** `not_null`, `unique`
- **Custom test:** Bitcoin address format validation
- **Fail-fast testing** with `severity: ERROR`
- Clear separation of staging and mart layers
- Macro-driven logic to avoid hard-coded transformations

---

## CI/CD Implementation

### Branching Strategy
- `main` → Production
- `dev` / feature branches → Development

### Pull Request Validation
On every pull request:
- `dbt deps`
- `dbt compile`
- `dbt test --select state:modified+`

Merges are blocked if:
- Compilation fails
- Any dbt test fails

### Environment Promotion
- Development schema: `DBT_DEV`
- Production schema: `DBT_PROD`
- Environment isolation enforced via dbt targets and Snowflake roles

### Deployment
On merge to `main`:
- `dbt run`
- `dbt test`
- dbt artifacts (`manifest.json`, `run_results.json`) stored for lineage and auditability

---

## How to Run Locally

```bash
dbt deps
dbt seed
dbt run
dbt test




Try running the following commands:
- dbt run
- dbt test


### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
