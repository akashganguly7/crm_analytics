
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select is_overdue
from "postgres"."standardized"."stg_activities"
where is_overdue is null



  
  
      
    ) dbt_internal_test