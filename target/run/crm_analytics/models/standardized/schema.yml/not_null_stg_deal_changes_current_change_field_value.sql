
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select current_change_field_value
from "postgres"."standardized"."stg_deal_changes"
where current_change_field_value is null



  
  
      
    ) dbt_internal_test