SELECT
    category,

    COUNT(DISTINCT product_id) AS total_products,

    ROUND(AVG(price), 2) AS average_price,

    ROUND(AVG(rating), 2) AS average_rating

FROM {{ ref('int_products_latest') }}

GROUP BY category