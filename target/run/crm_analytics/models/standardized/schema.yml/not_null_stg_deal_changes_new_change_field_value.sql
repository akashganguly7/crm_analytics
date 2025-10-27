
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select new_change_field_value
from "postgres"."standardized"."stg_deal_changes"
where new_change_field_value is null



  
  
      
    ) dbt_internal_test