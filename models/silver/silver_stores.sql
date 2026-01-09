{{ config(materialized='table') }}

SELECT
    Store_ID,
    Store_Name,
    City,
    State
FROM {{ source('retail_bronze', 'stores_raw') }}
WHERE Store_ID IS NOT NULL
