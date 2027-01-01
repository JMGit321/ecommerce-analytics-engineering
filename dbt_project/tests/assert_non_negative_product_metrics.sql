SELECT *

FROM {{ ref('mart_product_performance') }}

WHERE
    price < 0
    OR stock < 0
    OR discount_percentage < 0
    OR rating < 0