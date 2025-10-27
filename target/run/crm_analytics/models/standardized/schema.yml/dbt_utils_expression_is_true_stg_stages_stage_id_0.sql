
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  



select
    1
from "postgres"."standardized"."stg_stages"

where not(stage_id > 0)


  
  
      
    ) dbt_internal_test