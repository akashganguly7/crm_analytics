-- Standardized activities table
-- This model cleans and standardizes the raw activity data

with source_data as (
    select * from {{ source('postgres_public', 'activity') }}
    {% if is_incremental() %}
        where due_to::timestamp > (select max(due_date) from {{ this }})
    {% endif %}
),

deduplicated as (
    select *, 
           row_number() over (partition by activity_id order by due_to::timestamp desc) as rn
    from source_data
),

standardized as (
    select
        activity_id,
        type as activity_type,
        assigned_to_user as user_id,
        deal_id,
        case 
            when done = 'True' then true
            when done = 'False' then false
            else null
        end as is_completed,
        due_to::timestamp as due_date,
        case 
            when due_to::timestamp < current_timestamp and done = 'False' then true
            else false
        end as is_overdue,
        current_timestamp as load_time
    from deduplicated
    where rn = 1
)

select * from standardized
