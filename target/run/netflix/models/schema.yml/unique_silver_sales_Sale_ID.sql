select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    

select
    Sale_ID as unique_field,
    count(*) as n_records

from RETAIL_DB.public_retail_silver.silver_sales
where Sale_ID is not null
group by Sale_ID
having count(*) > 1



      
    ) dbt_internal_test