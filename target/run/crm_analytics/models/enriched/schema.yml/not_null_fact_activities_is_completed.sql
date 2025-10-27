
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select is_completed
from "postgres"."facts"."fact_activities"
where is_completed is null



  
  
      
    ) dbt_internal_test