
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  



select
    1
from "postgres"."standardized"."stg_activities"

where not(due_date <= current_date + interval '1 year')


  
  
      
    ) dbt_internal_test