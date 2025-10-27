
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select change_date_to
from "postgres"."standardized"."stg_deal_changes"
where change_date_to is null



  
  
      
    ) dbt_internal_test