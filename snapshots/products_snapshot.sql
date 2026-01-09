{% snapshot products_snapshot %}

{{
  config(
    target_schema='retail_silver',
    unique_key='Product_ID',
    strategy='check',
    check_cols=['Price']
  )
}}

SELECT
    Product_ID,
    Product_Name,
    Category,
    Price
FROM {{ ref('silver_products') }}

{% endsnapshot %}
