{{ config(
    materialized='incremental',
    unique_key='Sale_ID'
) }}

WITH base AS (
    SELECT
        s.Sale_ID,
        s.Store_ID,
        s.Product_ID,
        {{ standardize_date('s.Sale_Date') }} AS Sale_Date,
        s.Quantity,
        p.Price,
        s.Quantity * p.Price AS Total_Amount,
        ROW_NUMBER() OVER (
            PARTITION BY s.Sale_ID
            ORDER BY s.Sale_Date DESC
        ) AS rn
    FROM {{ source('retail_bronze', 'sales_raw') }} s
    JOIN {{ ref('silver_products') }} p
      ON s.Product_ID = p.Product_ID
    JOIN {{ ref('silver_stores') }} st
      ON s.Store_ID = st.Store_ID
    WHERE s.Quantity > 0

    {% if is_incremental() %}
      AND s.Sale_Date >
          (SELECT COALESCE(MAX(Sale_Date),'1900-01-01') FROM {{ this }})
    {% endif %}
)

SELECT
    Sale_ID,
    Store_ID,
    Product_ID,
    Sale_Date,
    Quantity,
    Total_Amount
FROM base
WHERE rn = 1
