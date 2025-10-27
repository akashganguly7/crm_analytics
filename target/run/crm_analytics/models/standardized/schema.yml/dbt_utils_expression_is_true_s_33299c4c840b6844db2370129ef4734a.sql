
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  



select
    1
from "postgres"."standardized"."stg_deal_changes"

where not(change_date_to >= change_date_from or change_date_from is null)


  
  
      
    ) dbt_internal_test