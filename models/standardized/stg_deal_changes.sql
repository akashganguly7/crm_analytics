-- Standardized deal changes table
-- This model cleans and standardizes the raw deal changes data

with source_data as (
    select distinct * from {{ source('postgres_public', 'deal_changes') }}
    {% if is_incremental() %}
        where change_time::timestamp > (select max(change_date_to) from {{ this }})
    {% endif %}
),

windowed as (
    select *,
           lag(changed_field_key) over w as previous_change_field_key,
           lag(new_value) over w as previous_change_field_value,
           lag(change_time::timestamp) over w as change_date_from
    from source_data
    window w as (partition by deal_id order by change_time::timestamp)
),

standardized as (
    select
        deal_id,
        previous_change_field_key,
        changed_field_key as current_change_field_key,
        previous_change_field_value,
        new_value as current_change_field_value,
        change_date_from,
        change_time::timestamp as change_date_to,
        current_timestamp as load_time
    from windowed
)

select * from standardized
