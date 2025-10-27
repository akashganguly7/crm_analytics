
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select load_time
from "postgres"."standardized"."stg_activity_types"
where load_time is null



  
  
      
    ) dbt_internal_test