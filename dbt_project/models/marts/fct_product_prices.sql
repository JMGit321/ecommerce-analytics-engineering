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