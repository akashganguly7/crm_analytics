
  
    

  create  table "postgres"."dimensions"."dim_activity_types__dbt_tmp"
  
  
    as
  
  (
    -- Activity types dimension table
-- This model creates a comprehensive activity types dimension with usage metrics

select * from "postgres"."standardized"."stg_activity_types"
  );
  