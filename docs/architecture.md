# Architecture

## Overview

The project follows the Medallion Architecture.

## Data Flow

DummyJSON API
    |
    v
Python API Ingestion
    |
    v
Bronze Layer
    |
    v
dbt Transformations
    |
    v
Silver Layer
    |
    v
Gold Layer
    |
    v
Databricks AI/BI Dashboard

## Layers

### Bronze

Stores raw API responses and ingestion metadata.

### Silver

Parses JSON payloads, standardizes attributes,
and prepares structured product datasets.

### Gold

Contains dimensions, snapshot facts,
and analytical data marts.

## Orchestration

Databricks Lakeflow Jobs coordinates
the ingestion and dbt transformation tasks.

## Main Technologies

- Python
- Databricks
- PySpark
- Delta Lake
- Unity Catalog
- dbt
- SQL