
      
  
    

        create or replace transient table RETAIL_DB.retail_silver.products_snapshot
         as
        (

    select *,
        md5(coalesce(cast(Product_ID as varchar ), '')
         || '|' || coalesce(cast(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as varchar ), '')
        ) as dbt_scd_id,
        to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
        to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
        nullif(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())), to_timestamp_ntz(convert_timezone('UTC', current_timestamp()))) as dbt_valid_to
    from (
        



SELECT
    Product_ID,
    Product_Name,
    Category,
    Price
FROM RETAIL_DB.public_retail_silver.silver_products

    ) sbq



        );
      
  
  