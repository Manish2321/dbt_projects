

SELECT
    Store_ID,
    Store_Name,
    City,
    State
FROM RETAIL_DB.retail_bronze.stores_raw
WHERE Store_ID IS NOT NULL