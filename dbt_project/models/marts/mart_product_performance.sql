SELECT
    p.product_id,
    p.title,
    p.description,
    p.category,
    p.brand,
    p.sku,
    p.price,
    p.discount_percentage,
    p.rating,
    p.stock,
    p.availability_status,
    p.minimum_order_quantity

FROM {{ ref('dim_products') }} AS p