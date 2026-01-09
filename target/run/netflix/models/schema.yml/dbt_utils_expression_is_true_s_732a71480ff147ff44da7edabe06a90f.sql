select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      

with meet_condition as (
    select * from RETAIL_DB.public_retail_silver.silver_sales where 1=1
)

select
    *
from meet_condition

where not(Quantity IDENTIFIER('Quantity') > 0)


      
    ) dbt_internal_test