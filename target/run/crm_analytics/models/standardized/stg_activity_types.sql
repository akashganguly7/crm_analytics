
  
    

  create  table "postgres"."standardized"."stg_activity_types__dbt_tmp"
  
  
    as
  
  (
    -- Standardized activity types table
-- This model cleans and standardizes the raw activity types data

with source_data as (
    select distinct * from "postgres"."public"."activity_types"
),

standardized as (
    select
        id as activity_type_id,
        name as activity_type_name,
        case 
            when active = 'Yes' then true
            when active = 'No' then false
            else null
        end as is_active,
        type as activity_type_key,
        current_timestamp as load_time
    from source_data
)

select * from standardized
  );
  