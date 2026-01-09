{{ config(materialized='table') }}

SELECT
    Product_ID,
    Product_Name,
    Category,
    Price
FROM {{ source('retail_bronze', 'products_raw') }}
WHERE Product_ID IS NOT NULL
