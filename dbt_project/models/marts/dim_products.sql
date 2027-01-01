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
    minimum_order_quantity

FROM {{ ref('int_products_latest') }}