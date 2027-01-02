{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key = 'snapshot_key'
    )
}}

WITH snapshots AS (

    SELECT
        product_id,
        batch_id,
        ingested_at,
        ingestion_date,
        price,
        discount_percentage,
        stock,

        CONCAT(
            CAST(product_id AS STRING),
            '_',
            batch_id
        ) AS snapshot_key

    FROM {{ ref('stg_products') }}

    {% if is_incremental() %}

        WHERE ingestion_date >= (

            SELECT
                COALESCE(
                    DATE_SUB(MAX(ingestion_date), 1),
                    CAST('1900-01-01' AS DATE)
                )

            FROM {{ this }}

        )

    {% endif %}

)

SELECT
    snapshot_key,
    product_id,
    batch_id,
    ingested_at,
    ingestion_date,
    price,
    discount_percentage,
    stock

FROM snapshots