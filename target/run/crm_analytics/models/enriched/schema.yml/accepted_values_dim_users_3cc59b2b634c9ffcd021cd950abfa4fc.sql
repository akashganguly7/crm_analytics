
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        activity_status as value_field,
        count(*) as n_records

    from "postgres"."dimensions"."dim_users"
    group by activity_status

)

select *
from all_values
where value_field not in (
    'Active','Low Activity','Inactive'
)



  
  
      
    ) dbt_internal_test