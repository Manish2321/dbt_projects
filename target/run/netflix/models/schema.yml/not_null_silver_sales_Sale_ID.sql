select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select Sale_ID
from RETAIL_DB.public_retail_silver.silver_sales
where Sale_ID is null



      
    ) dbt_internal_test