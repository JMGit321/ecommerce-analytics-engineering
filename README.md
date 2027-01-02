# E-commerce Analytics Engineering

**An end-to-end Analytics Engineering project focused on transforming raw e-commerce data into reliable, structured, and analytics-ready data products.**

[![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)](https://www.python.org/)
[![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=flat&logo=databricks&logoColor=white)](https://www.databricks.com/)
[![dbt](https://img.shields.io/badge/dbt-FF694B?style=flat&logo=dbt&logoColor=white)](https://www.getdbt.com/)
[![PySpark](https://img.shields.io/badge/PySpark-E25A1C?style=flat&logo=apachespark&logoColor=white)](https://spark.apache.org/docs/latest/api/python/)
[![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat&logo=postgresql&logoColor=white)](https://www.databricks.com/product/databricks-sql)
[![Delta Lake](https://img.shields.io/badge/Delta_Lake-00ADD4?style=flat&logo=delta&logoColor=white)](https://delta.io/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat&logo=github&logoColor=white)](https://github.com/)

---

## Overview

This project implements an end-to-end data pipeline for an e-commerce analytics environment, applying modern Data Engineering and Analytics Engineering practices.

Product data is extracted from a public REST API, ingested into Databricks, stored using Delta Lake, and transformed with dbt into structured analytical models designed to support business intelligence and data-driven decision-making.

The solution follows the **Medallion Architecture**, organizing data processing into three layers: Bronze, Silver, and Gold.

Developed directly in Databricks, the project integrates API ingestion, SQL transformations, automated data quality tests, incremental processing, workflow orchestration, and interactive analytics.

---

## Architecture

The architecture combines Python-based ingestion, Delta Lake storage, dbt transformations, automated validation, and Databricks AI/BI dashboards.

```mermaid
flowchart TD
    A["DummyJSON Products API"] --> B["Python Ingestion"]
    B --> C["Bronze Layer<br/>Raw Data"]
    C --> D["Silver Layer<br/>Cleaned & Transformed Data"]
    D --> E["Gold Layer<br/>Dimensional Models"]
    E --> F["Databricks AI/BI Dashboard"]

    G["dbt"] -.-> D
    G -.-> E

    H["Data Quality Tests"] -.-> E
    I["Lakeflow Jobs"] -.-> B
    I -.-> G
```

### Data Layers

| Layer | Purpose |
|---|---|
| **Bronze** | Stores raw API data along with ingestion metadata. |
| **Silver** | Applies data cleaning, standardization, deduplication, and transformation rules. |
| **Gold** | Provides dimensional models and business-ready analytical datasets. |

### Data Flow

1. Extract product data from the DummyJSON REST API.
2. Persist raw records in Delta Lake.
3. Parse and standardize product attributes using dbt.
4. Apply deduplication and business transformation rules.
5. Build dimensional models and analytical datasets.
6. Validate data quality through automated tests.
7. Deliver business insights through Databricks AI/BI Dashboards.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | API integration and data ingestion |
| SQL | Data transformation and analytical queries |
| Databricks | Data processing and analytics platform |
| PySpark | Distributed data processing |
| Delta Lake | Reliable and transactional data storage |
| dbt | SQL transformations, testing, and documentation |
| dbt-databricks | Integration between dbt and Databricks |
| Unity Catalog | Data organization and governance |
| Lakeflow Jobs | Pipeline orchestration |
| Databricks AI/BI | Data visualization and analytics |
| Git & GitHub | Version control and collaboration |

---

## Data Source

The project uses the [DummyJSON Products API](https://dummyjson.com/docs/products) as its primary data source.

The API provides simulated e-commerce product information, including:

- Product ID and title
- Description and category
- Price and discount information
- Rating and stock availability
- Brand and product metadata

**API Endpoint:** [https://dummyjson.com/products](https://dummyjson.com/products)

---

## Analytical Data Model

The Gold layer follows a dimensional modeling approach, organizing data into analytical models designed for reporting and business intelligence.

### Gold Models

| Model | Description |
|---|---|
| `dim_products` | Product attributes and descriptive information. |
| `dim_categories` | Category-level information and aggregated metrics. |
| `fct_product_prices` | Product price snapshots over ingestion time. |
| `mart_product_performance` | Consolidated analytical dataset for product performance reporting. |

### Silver Models

| Model | Description |
|---|---|
| `stg_products` | Parses and standardizes raw product records. |
| `int_products_latest` | Returns the latest available record for each product. |

### Data Lineage

```mermaid
flowchart LR
    A["products_raw"] --> B["stg_products"]
    B --> C["int_products_latest"]
    C --> D["dim_products"]
    C --> E["dim_categories"]
    B --> F["fct_product_prices"]
    D --> G["mart_product_performance"]
    G --> H["AI/BI Dashboard"]
```

---

## Dashboard Preview

The **E-commerce Product Performance** dashboard provides an analytical overview of product and category performance through interactive visualizations, key performance indicators, and detailed tables.

![E-commerce Product Performance Dashboard](docs/images/dashboard-preview.png)

### Key Metrics

- Total products
- Average product price
- Average product rating
- Average discount percentage
- Stock distribution
- Category performance

### Dashboard Features

- Interactive visualizations.
- Category-level analysis.
- Product performance monitoring.
- Stock availability analysis.
- Discount analysis.
- Comparison of average prices and ratings across categories.

### Dashboard Access

The interactive dashboard is hosted on Databricks AI/BI.

Access to the live dashboard depends on Databricks workspace permissions. A visual preview is available directly in this repository.

---

## Data Quality

Data quality is validated through automated dbt tests and custom SQL validations.

The objective is to identify inconsistencies and ensure that analytical models meet the expected data requirements before downstream consumption.

### Validation Rules

- Product identifier uniqueness.
- Required field validation.
- Referential integrity.
- Non-negative product prices.
- Non-negative stock quantities.
- Non-negative discount percentages.
- Non-negative product ratings.
- Unique product snapshot keys.

### Test Execution

Run dbt tests independently:

```bash
dbt test
```

To execute transformations and data quality validations together:

```bash
dbt build
```

### Test Results

![dbt Data Quality Tests](docs/images/dbt-tests.png)

---

## Incremental Processing

The `fct_product_prices` model uses incremental materialization with a Delta Lake MERGE strategy.

This approach allows the pipeline to process new ingestion batches without rebuilding the entire historical fact table on every execution.

### Key Benefits

- Reduced unnecessary data processing.
- Historical product snapshot preservation.
- Duplicate prevention through unique snapshot keys.
- Incremental processing of new ingestion batches.
- Support for late-arriving records within the configured lookback window.

### Incremental Strategy

| Configuration | Value |
|---|---|
| Materialization | Incremental |
| Strategy | Merge |
| Unique Key | `snapshot_key` |
| Storage Format | Delta Lake |

### Full Refresh

To rebuild the incremental model:

```bash
dbt run --select fct_product_prices --full-refresh
```

### Incremental Execution

To process new data incrementally:

```bash
dbt run --select fct_product_prices
```

---

## Pipeline Orchestration

The pipeline is orchestrated using **Databricks Lakeflow Jobs**, coordinating ingestion, dbt transformations, and Gold layer validation.

### Workflow

The workflow consists of three dependent tasks executed in sequence:

```mermaid
flowchart TD
    A["Task 1<br/>ingest_products"] --> B["Task 2<br/>dbt_transformations"]
    B --> C["Task 3<br/>validate_gold"]
```

### Workflow Preview

The following screenshot shows the configured Databricks workflow and its task dependencies.

![Databricks Workflow Orchestration](docs/images/workflow-orchestration.png)

### Job Tasks

| Task | Type | Responsibility |
|---|---|---|
| `ingest_products` | Notebook | Extracts product data from the API and stores raw records in Bronze. |
| `dbt_transformations` | dbt | Executes transformations and configured data quality tests. |
| `validate_gold` | Notebook | Validates the resulting Gold analytical dataset. |

---

## Repository Structure

```text
ecommerce-analytics-engineering/
│
├── notebooks/
│   ├── 00_setup_catalog
│   ├── 01_ingest_products
│   └── 02_validate_gold
│
├── dbt_project/
│   ├── models/
│   │   ├── staging/
│   │   │   ├── sources.yml
│   │   │   └── stg_products.sql
│   │   ├── intermediate/
│   │   │   └── int_products_latest.sql
│   │   └── marts/
│   │       ├── dim_products.sql
│   │       ├── dim_categories.sql
│   │       ├── fct_product_prices.sql
│   │       ├── mart_product_performance.sql
│   │       └── schema.yml
│   ├── macros/
│   │   └── generate_schema_name.sql
│   ├── tests/
│   │   └── assert_non_negative_product_metrics.sql
│   └── dbt_project.yml
│
├── dashboards/
│   └── README.md
│
├── docs/
│   ├── architecture.md
│   ├── pipeline-execution.md
│   └── images/
│       ├── dashboard-preview.png
│       ├── workflow-orchestration.png
│       ├── dbt-tests.png
│       └── catalog.png
│
├── README.md
└── .gitignore
```

---

## Getting Started

### Prerequisites

- Databricks workspace.
- Unity Catalog enabled.
- SQL Warehouse available.
- Databricks Git integration.
- Databricks dbt task support and a compatible `dbt-databricks` environment.
- Permissions to create and query tables in Unity Catalog.

### 1. Clone the Repository

```bash
git clone https://github.com/JMGit321/ecommerce-analytics-engineering.git
```

### 2. Configure the Databricks Environment

Create or configure the following Unity Catalog structure:

```text
workspace
├── bronze
├── silver
└── gold
```

### 3. Execute the Ingestion Notebook

Run the following notebook in Databricks:

```text
notebooks/01_ingest_products
```

This notebook extracts product records from the REST API and persists the raw data in the Bronze layer.

### 4. Configure the dbt Task

Configure a Databricks dbt task with the following parameters:

| Parameter | Value |
|---|---|
| Project Directory | `dbt_project` |
| Warehouse Catalog | `workspace` |
| Warehouse Schema | `silver` |
| Source | Git provider |

### 5. Execute the Transformations

Run the following commands through the Databricks dbt task:

```bash
dbt deps
dbt build
```

### 6. Validate the Gold Layer

Run a query to inspect the final analytical dataset:

```sql
SELECT *
FROM workspace.gold.mart_product_performance
LIMIT 10;
```

### 7. Execute the Pipeline

Run the configured Databricks Lakeflow Job to execute the complete workflow.

### 8. Explore the Dashboard

Open the **E-commerce Product Performance** dashboard in Databricks AI/BI.

For additional execution details, see [Pipeline Execution](docs/pipeline-execution.md).

---

## Key Features

- REST API data ingestion using Python.
- Medallion Architecture implementation.
- Delta Lake storage.
- SQL transformations with dbt.
- Dimensional data modeling.
- Automated data quality tests.
- Incremental data processing.
- Automated pipeline orchestration.
- Interactive dashboards with Databricks AI/BI.
- Version control using Git and GitHub.

---

## Project Roadmap

- [x] Repository and project setup.
- [x] Databricks environment configuration.
- [x] API data ingestion.
- [x] Bronze layer implementation.
- [x] dbt project configuration.
- [x] Silver layer transformations.
- [x] Gold dimensional modeling.
- [x] Data quality tests.
- [x] Incremental processing.
- [x] Pipeline orchestration.
- [x] Databricks AI/BI dashboard.
- [x] Technical documentation.

---

## Expected Outcomes

This project demonstrates practical knowledge and hands-on experience with:

- Modern data architecture.
- API data ingestion and transformation.
- Analytics Engineering with dbt.
- Dimensional data modeling.
- Automated data quality validation.
- Incremental data processing.
- Workflow orchestration.
- Business intelligence and analytical reporting.
- Data governance and organization.
- Version control and collaborative development.

---

## Documentation

- [Project Architecture](docs/architecture.md)
- [Pipeline Execution](docs/pipeline-execution.md)
- [Dashboard Documentation](dashboards/README.md)

---

## Project Status

**Status:** Completed

**Version:** `v1.0.0`

---

## Author

**José Maria**

BI Analyst | Analytics Engineering | Python | SQL | Databricks | dbt

- [GitHub](https://github.com/JMGit321)
- [LinkedIn](https://www.linkedin.com/in/jose-maria-5aa823206/)

---

*Built as a hands-on Analytics Engineering portfolio project using Databricks, dbt, Python, and SQL.*