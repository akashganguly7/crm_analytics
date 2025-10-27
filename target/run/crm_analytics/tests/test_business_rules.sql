
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Test business rules and logic consistency
-- This test validates that business logic is working correctly

with business_rule_violations as (
    -- Check that overdue activities are not completed
    select 'overdue_but_completed' as rule_violation, count(*) as violation_count
    from "postgres"."standardized"."stg_activities"
    where is_overdue = true and is_completed = true
    
    union all
    
    -- Check that completion rate doesn't exceed 100%
    select 'completion_rate_over_100' as rule_violation, count(*) as violation_count
    from "postgres"."dimensions"."dim_users"
    where completion_rate > 100
    
    union all
    
    -- Check that change dates are logical (to >= from)
    select 'invalid_change_dates' as rule_violation, count(*) as violation_count
    from "postgres"."standardized"."stg_deal_changes"
    where change_date_from is not null 
      and change_date_to is not null 
      and change_date_to < change_date_from
    
    union all
    
    -- Check that stage categories are properly assigned
    select 'invalid_stage_categories' as rule_violation, count(*) as violation_count
    from "postgres"."standardized"."stg_stages"
    where stage_category is null and stage_id is not null
)

select rule_violation, violation_count
from business_rule_violations
where violation_count > 0
  
  
      
    ) dbt_internal_test