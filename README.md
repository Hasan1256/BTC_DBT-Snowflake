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

## Data Architecture



Try running the following commands:
- dbt run
- dbt test


### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
