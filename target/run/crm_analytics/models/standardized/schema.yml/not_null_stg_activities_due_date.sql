
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select due_date
from "postgres"."standardized"."stg_activities"
where due_date is null



  
  
      
    ) dbt_internal_test