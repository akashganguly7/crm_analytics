
  
    

  create  table "postgres"."dimensions"."dim_users__dbt_tmp"
  
  
    as
  
  (
    -- Enriched users dimension table
-- This model creates a comprehensive user dimension with additional attributes

with users as (
    select * from "postgres"."standardized"."stg_users"
),

user_activity_summary as (
    select
        user_id,
        count(*) as total_activities,
        count(*) filter (where is_completed = true) as completed_activities,
        count(*) filter (where is_overdue = true) as overdue_activities,
        min(due_date) as first_activity_date,
        max(due_date) as last_activity_date
    from "postgres"."standardized"."stg_activities"
    group by user_id
)

select
    u.user_id,
    u.user_name,
    u.user_email,
    u.last_modified,
    coalesce(ua.total_activities, 0) as total_activities,
    coalesce(ua.completed_activities, 0) as completed_activities,
    coalesce(ua.overdue_activities, 0) as overdue_activities,
    case 
        when ua.total_activities > 0 then 
            round((ua.completed_activities::numeric / ua.total_activities) * 100, 2)
        else 0::numeric 
    end as completion_rate,
    ua.first_activity_date,
    ua.last_activity_date,
    case 
        when ua.last_activity_date < current_date - interval '30 days' then 'Inactive'
        when ua.last_activity_date < current_date - interval '7 days' then 'Low Activity'
        else 'Active'
    end as activity_status
from users u
left join user_activity_summary ua on u.user_id = ua.user_id
  );
  