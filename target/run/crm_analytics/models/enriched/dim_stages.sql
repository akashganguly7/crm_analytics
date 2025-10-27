
  
    

  create  table "postgres"."dimensions"."dim_stages__dbt_tmp"
  
  
    as
  
  (
    -- Stages dimension lookup table
-- Simple lookup table for stage information

with stages as (
    select * from "postgres"."standardized"."stg_stages"
)

select
    stage_id,
    stage_name
from stages
  );
  