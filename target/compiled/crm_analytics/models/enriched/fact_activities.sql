-- Activities fact table
-- This model creates a fact table with core activity metrics and foreign keys

with activities as (
    select * from "postgres"."standardized"."stg_activities"
    
        where load_time > (select max(load_time) from "postgres"."facts"."fact_activities")
    
)

select
    -- Primary key
    a.activity_id,
    
    -- Foreign keys
    a.user_id,
    a.deal_id,
    a.activity_type,
    
    -- Core metrics
    a.is_completed,
    a.due_date,
    a.is_overdue,
    
    -- Time-based metrics
    case 
        when a.due_date < current_timestamp and a.is_completed = false then 
            round(extract(epoch from (current_timestamp - a.due_date)) / 3600, 2)
        else null
    end as hours_overdue,
    
    case 
        when a.due_date > current_timestamp and a.is_completed = false then
            round(extract(epoch from (a.due_date - current_timestamp)) / 3600, 2)
        else null
    end as hours_until_due,
    
    -- Load timestamp
    current_timestamp as load_time

from activities a