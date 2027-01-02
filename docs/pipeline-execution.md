# Pipeline Execution

## Overview

The E-commerce Analytics Engineering pipeline
extracts product data from the DummyJSON API,
stores raw records in Delta Lake, and transforms
the data using dbt.

## Workflow

1. Execute the product API ingestion notebook.
2. Persist raw records in the Bronze layer.
3. Execute dbt transformations.
4. Run dbt data quality tests.
5. Validate the Gold analytical mart.

## Main Components

- Databricks notebooks
- Unity Catalog
- Delta Lake
- dbt Core
- dbt-databricks
- Lakeflow Jobs

## Main Tables

- workspace.bronze.products_raw
- workspace.silver.stg_products
- workspace.silver.int_products_latest
- workspace.gold.dim_products
- workspace.gold.dim_categories
- workspace.gold.fct_product_prices
- workspace.gold.mart_product_performance

## Final Output

workspace.gold.mart_product_performance