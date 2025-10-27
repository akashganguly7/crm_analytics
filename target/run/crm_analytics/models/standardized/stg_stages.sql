
  
    

  create  table "postgres"."standardized"."stg_stages__dbt_tmp"
  
  
    as
  
  (
    -- Standardized stages table
-- This model cleans and standardizes the raw stages data

with source_data as (
    select distinct * from "postgres"."public"."stages"
),

standardized as (
    select
        stage_id,
        stage_name,
        -- Categorize stages
        case 
            when stage_id in (1, 2, 3) then 'Early Stage'
            when stage_id in (4, 5, 6) then 'Mid Stage'
            when stage_id in (7, 8, 9) then 'Late Stage'
        end as stage_category,
        current_timestamp as load_time
    from source_data
)

select * from standardized
  );
  