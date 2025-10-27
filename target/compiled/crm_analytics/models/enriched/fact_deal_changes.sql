-- Deal changes fact table
-- This model creates a comprehensive fact table for deal change events

with deal_changes as (
    select * from "postgres"."standardized"."stg_deal_changes"
    
        where load_time > (select max(load_time) from "postgres"."facts"."fact_deal_changes")
    
)

select
    -- Fact table key
    deal_id,
    current_change_field_key,
    previous_change_field_key,
    
    -- Measures
    current_change_field_value,
    previous_change_field_value,
    change_date_from,
    change_date_to,
    load_time,
    
    -- Change type classification
    case 
        when current_change_field_key = 'stage_id' then 'Stage Change'
        when current_change_field_key = 'user_id' then 'Owner Change'
        when current_change_field_key = 'lost_reason' then 'Lost Reason Change'
        when current_change_field_key = 'add_time' then 'Deal Creation'
        else 'Other Field Change'
    end as change_type,
    
    -- Change significance
    case 
        when current_change_field_key = 'stage_id' and previous_change_field_key = 'stage_id' then 'Stage Progression'
        when current_change_field_key = 'user_id' and previous_change_field_key = 'user_id' then 'Owner Reassignment'
        when current_change_field_key = 'lost_reason' then 'Deal Lost'
        when current_change_field_key = 'add_time' then 'Deal Created'
        else 'Field Update'
    end as change_significance,
    
    -- Time between changes (if previous change exists)
    case 
        when change_date_from is not null then
            extract(epoch from (change_date_to - change_date_from)) / 3600
        else null
    end as hours_since_previous_change

from deal_changes