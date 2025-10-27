
  
    

  create  table "postgres"."standardized"."stg_users__dbt_tmp"
  
  
    as
  
  (
    -- Standardized users table
-- This model cleans and standardizes the raw users data

with source_data as (
    select * from "postgres"."public"."users"
),

standardized as (
    select
        id as user_id,
        name as user_name,
        email as user_email,
        modified::timestamp as last_modified
    from source_data
)

select * from standardized
  );
  