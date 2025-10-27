
      
        
        
        delete from "postgres"."facts"."fact_deal_changes" as DBT_INTERNAL_DEST
        where (deal_id || '-' || change_date_to::text) in (
            select distinct deal_id || '-' || change_date_to::text
            from "fact_deal_changes__dbt_tmp205005004025" as DBT_INTERNAL_SOURCE
        );

    

    insert into "postgres"."facts"."fact_deal_changes" ("deal_id", "current_change_field_key", "previous_change_field_key", "current_change_field_value", "previous_change_field_value", "change_date_from", "change_date_to", "load_time", "change_type", "change_significance", "hours_since_previous_change")
    (
        select "deal_id", "current_change_field_key", "previous_change_field_key", "current_change_field_value", "previous_change_field_value", "change_date_from", "change_date_to", "load_time", "change_type", "change_significance", "hours_since_previous_change"
        from "fact_deal_changes__dbt_tmp205005004025"
    )
  