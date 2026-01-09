

SELECT
    Product_ID,
    Product_Name,
    Category,
    Price
FROM RETAIL_DB.retail_bronze.products_raw
WHERE Product_ID IS NOT NULL