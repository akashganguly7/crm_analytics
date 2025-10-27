
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select change_significance
from "postgres"."facts"."fact_deal_changes"
where change_significance is null



  
  
      
    ) dbt_internal_test