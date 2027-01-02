# E-commerce Analytics Engineering

**An end-to-end analytics engineering project focused on transforming raw e-commerce data into reliable, structured, and analytics-ready data products.**

[![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)](https://www.python.org/)
[![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=flat&logo=databricks&logoColor=white)](https://www.databricks.com/)
[![dbt](https://img.shields.io/badge/dbt-FF694B?style=flat&logo=dbt&logoColor=white)](https://www.getdbt.com/)
[![PySpark](https://img.shields.io/badge/PySpark-E25A1C?style=flat&logo=apachespark&logoColor=white)](https://spark.apache.org/docs/latest/api/python/)

---

## Overview

This project implements an end-to-end data pipeline for an e-commerce analytics environment, using modern data engineering and analytics engineering practices.

Data is extracted from a public REST API, stored in a Delta Lake architecture, transformed through dbt, and organized into analytical models designed to support business intelligence and data-driven decision-making.

The project follows the **Medallion Architecture**, separating data processing into Bronze, Silver, and Gold layers.

## Architecture

```mermaid
flowchart TD
    A["DummyJSON Products API"] --> B["Python Ingestion"]
    B --> C["Bronze Layer<br/>Raw Data"]
    C --> D["Silver Layer<br/>Cleaned & Transformed Data"]
    D --> E["Gold Layer<br/>Dimensional Models"]
    E --> F["Databricks AI/BI Dashboard"]
    
    G["dbt"] -.-> D
    G -.-> E
```

### Data Layers

| Layer | Purpose |
|---|---|
| **Bronze** | Stores raw API data with ingestion metadata. |
| **Silver** | Applies data cleaning, standardization, and transformation rules. |
| **Gold** | Provides dimensional models and business-ready analytical datasets. |

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | API integration and data ingestion |
| Databricks | Data processing and platform |
| PySpark | Distributed data transformations |
| Delta Lake | Reliable data storage |
| dbt Core | SQL transformations, testing, and documentation |
| Unity Catalog | Data organization and governance |
| Lakeflow Jobs | Pipeline orchestration |
| Databricks AI/BI | Data visualization and analytics |
| Git & GitHub | Version control and collaboration |

## Data Source

The project uses the [DummyJSON Products API](https://dummyjson.com/docs/products) as its data source.

The API provides product information such as:

- Product ID and title
- Description and category
- Price and discount information
- Rating and stock availability
- Brand and product metadata

## Analytical Data Model

The Gold layer is designed around a dimensional modeling approach.

| Model | Description |
|---|---|
| `dim_products` | Product attributes and descriptive information. |
| `dim_categories` | Product category information. |
| `fct_product_prices` | Product price snapshots over ingestion time. |
| `mart_product_performance` | Analytical dataset for product performance reporting. |

## Key Features

The project roadmap includes:

- REST API data ingestion using Python.
- Medallion Architecture implementation.
- Delta Lake storage.
- SQL transformations with dbt.
- Dimensional data modeling.
- Data quality tests and documentation.
- Incremental data processing.
- Automated pipeline orchestration.
- Interactive dashboards with Databricks AI/BI.

## Repository Structure

```text
ecommerce-analytics-engineering/
│
├── notebooks/
│   ├── 00_setup_catalog
│   └── 01_ingest_products
│
├── dbt_project/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   ├── macros/
│   ├── tests/
│   └── dbt_project.yml
│
├── dashboards/
├── docs/
├── README.md
└── .gitignore
```

## Project Roadmap

- [ ] Repository and project setup
- [ ] Databricks environment configuration
- [ ] API data ingestion
- [ ] Bronze layer implementation
- [ ] dbt project configuration
- [ ] Silver layer transformations
- [ ] Gold dimensional modeling
- [ ] Data quality tests
- [ ] Incremental processing
- [ ] Pipeline orchestration
- [ ] Databricks AI/BI dashboard
- [ ] Technical documentation

## Expected Outcomes

By the end of this project, the goal is to deliver a reproducible analytics engineering pipeline that demonstrates practical knowledge of:

- Modern data architecture
- Data ingestion and transformation
- Analytics engineering with dbt
- Data modeling and quality
- Workflow orchestration
- Business intelligence

---

**Project Status:** In Development

**Author:** José Maria
