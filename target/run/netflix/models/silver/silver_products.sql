
  
    

        create or replace transient table RETAIL_DB.public_retail_silver.silver_products
         as
        (

SELECT
    Product_ID,
    Product_Name,
    Category,
    Price
FROM RETAIL_DB.retail_bronze.products_raw
WHERE Product_ID IS NOT NULL
        );
      
  