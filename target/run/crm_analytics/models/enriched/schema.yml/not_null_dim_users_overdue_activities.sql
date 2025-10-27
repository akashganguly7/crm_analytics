
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select overdue_activities
from "postgres"."dimensions"."dim_users"
where overdue_activities is null



  
  
      
    ) dbt_internal_test