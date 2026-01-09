-- back compat for old kwarg name
  
  begin;
    
        
            
            
        
    

    

    merge into RETAIL_DB.public_retail_silver.silver_sales as DBT_INTERNAL_DEST
        using RETAIL_DB.public_retail_silver.silver_sales__dbt_tmp as DBT_INTERNAL_SOURCE
        on (
                DBT_INTERNAL_SOURCE.Sale_ID = DBT_INTERNAL_DEST.Sale_ID
            )

    
    when matched then update set
        "SALE_ID" = DBT_INTERNAL_SOURCE."SALE_ID","STORE_ID" = DBT_INTERNAL_SOURCE."STORE_ID","PRODUCT_ID" = DBT_INTERNAL_SOURCE."PRODUCT_ID","SALE_DATE" = DBT_INTERNAL_SOURCE."SALE_DATE","QUANTITY" = DBT_INTERNAL_SOURCE."QUANTITY","TOTAL_AMOUNT" = DBT_INTERNAL_SOURCE."TOTAL_AMOUNT"
    

    when not matched then insert
        ("SALE_ID", "STORE_ID", "PRODUCT_ID", "SALE_DATE", "QUANTITY", "TOTAL_AMOUNT")
    values
        ("SALE_ID", "STORE_ID", "PRODUCT_ID", "SALE_DATE", "QUANTITY", "TOTAL_AMOUNT")

;
    commit;