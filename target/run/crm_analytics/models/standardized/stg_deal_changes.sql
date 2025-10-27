
      
        
        
        delete from "postgres"."standardized"."stg_deal_changes" as DBT_INTERNAL_DEST
        where (deal_id || '-' || change_date_to::text) in (
            select distinct deal_id || '-' || change_date_to::text
            from "stg_deal_changes__dbt_tmp205004781813" as DBT_INTERNAL_SOURCE
        );

    

    insert into "postgres"."standardized"."stg_deal_changes" ("deal_id", "previous_change_field_key", "current_change_field_key", "previous_change_field_value", "current_change_field_value", "change_date_from", "change_date_to", "load_time")
    (
        select "deal_id", "previous_change_field_key", "current_change_field_key", "previous_change_field_value", "current_change_field_value", "change_date_from", "change_date_to", "load_time"
        from "stg_deal_changes__dbt_tmp205004781813"
    )
  