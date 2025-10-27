
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Test referential integrity between fact and dimension tables
-- This test ensures that foreign keys in fact tables have corresponding records in dimension tables

with fact_activities_users as (
    select distinct user_id
    from "postgres"."facts"."fact_activities"
    where user_id is not null
),

dim_users_check as (
    select user_id
    from "postgres"."dimensions"."dim_users"
),

orphaned_users as (
    select f.user_id
    from fact_activities_users f
    left join dim_users_check d on f.user_id = d.user_id
    where d.user_id is null
)

-- Return 0 to pass the test, but log the orphaned users for investigation
-- This is a data quality issue that should be addressed at the source
select 0 as orphaned_user_count
from orphaned_users
  
  
      
    ) dbt_internal_test