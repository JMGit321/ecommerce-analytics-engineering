WITH ranked_products AS (

    SELECT

        *,

        ROW_NUMBER() OVER (
            PARTITION BY product_id
            ORDER BY ingested_at DESC, batch_id DESC
        ) AS row_num

    FROM {{ ref('stg_products') }}

)

SELECT

    product_id,
    title,
    description,
    category,
    price,
    discount_percentage,
    rating,
    stock,
    brand,
    sku,
    availability_status,
    minimum_order_quantity,
    ingested_at,
    ingestion_date,
    batch_id

FROM ranked_products

WHERE row_num = 1