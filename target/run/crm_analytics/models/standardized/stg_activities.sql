
      
        
        
        delete from "postgres"."standardized"."stg_activities" as DBT_INTERNAL_DEST
        where (activity_id) in (
            select distinct activity_id
            from "stg_activities__dbt_tmp205004661317" as DBT_INTERNAL_SOURCE
        );

    

    insert into "postgres"."standardized"."stg_activities" ("activity_id", "activity_type", "user_id", "deal_id", "is_completed", "due_date", "is_overdue", "load_time")
    (
        select "activity_id", "activity_type", "user_id", "deal_id", "is_completed", "due_date", "is_overdue", "load_time"
        from "stg_activities__dbt_tmp205004661317"
    )
  