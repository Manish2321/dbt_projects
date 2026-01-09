
  
    

        create or replace transient table RETAIL_DB.public_retail_silver.silver_stores
         as
        (

SELECT
    Store_ID,
    Store_Name,
    City,
    State
FROM RETAIL_DB.retail_bronze.stores_raw
WHERE Store_ID IS NOT NULL
        );
      
  