WITH source_data AS (

    SELECT
        product_id,
        raw_payload,
        ingested_at,
        ingestion_date,
        batch_id

    FROM {{ source('bronze', 'products_raw') }}

),

parsed_data AS (

    SELECT

        product_id,

        from_json(
            raw_payload,
            '
            STRUCT<
                id: BIGINT,
                title: STRING,
                description: STRING,
                category: STRING,
                price: DOUBLE,
                discountPercentage: DOUBLE,
                rating: DOUBLE,
                stock: BIGINT,
                brand: STRING,
                sku: STRING,
                availabilityStatus: STRING,
                minimumOrderQuantity: BIGINT
            >
            '
        ) AS product,

        ingested_at,
        ingestion_date,
        batch_id

    FROM source_data

),

standardized AS (

    SELECT

        product_id,

        product.title AS title,

        product.description AS description,

        LOWER(TRIM(product.category)) AS category,

        product.price AS price,

        product.discountPercentage AS discount_percentage,

        product.rating AS rating,

        product.stock AS stock,

        product.brand AS brand,

        product.sku AS sku,

        product.availabilityStatus AS availability_status,

        product.minimumOrderQuantity AS minimum_order_quantity,

        ingested_at,
        ingestion_date,
        batch_id

    FROM parsed_data

),

deduplicated AS (

    SELECT

        *,

        ROW_NUMBER() OVER (
            PARTITION BY product_id, batch_id
            ORDER BY ingested_at DESC
        ) AS row_num

    FROM standardized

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

FROM deduplicated

WHERE row_num = 1