
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select last_modified
from "postgres"."standardized"."stg_users"
where last_modified is null



  
  
      
    ) dbt_internal_test