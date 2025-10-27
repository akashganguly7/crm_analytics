
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Test data quality rules across the entire data pipeline
-- This test checks for common data quality issues

with data_quality_issues as (
    -- Check for future dates in activities
    select 'future_due_dates' as issue_type, count(*) as issue_count
    from "postgres"."standardized"."stg_activities"
    where due_date > current_timestamp + interval '1 year'
    
    union all
    
    -- Check for negative completion rates
    select 'negative_completion_rates' as issue_type, count(*) as issue_count
    from "postgres"."dimensions"."dim_users"
    where completion_rate < 0
    
    union all
    
    -- Check for impossible time differences
    select 'negative_time_differences' as issue_type, count(*) as issue_count
    from "postgres"."facts"."fact_deal_changes"
    where hours_since_previous_change < 0
    
    union all
    
    -- Check for activities with no user
    select 'activities_without_user' as issue_type, count(*) as issue_count
    from "postgres"."standardized"."stg_activities"
    where user_id is null
    
    union all
    
    -- Check for deal changes with no deal
    select 'deal_changes_without_deal' as issue_type, count(*) as issue_count
    from "postgres"."standardized"."stg_deal_changes"
    where deal_id is null
)

select issue_type, issue_count
from data_quality_issues
where issue_count > 0
  
  
      
    ) dbt_internal_test