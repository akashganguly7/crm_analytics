
      
        
        
        delete from "postgres"."facts"."fact_activities" as DBT_INTERNAL_DEST
        where (activity_id) in (
            select distinct activity_id
            from "fact_activities__dbt_tmp205004928969" as DBT_INTERNAL_SOURCE
        );

    

    insert into "postgres"."facts"."fact_activities" ("activity_id", "user_id", "deal_id", "activity_type", "is_completed", "due_date", "is_overdue", "hours_overdue", "hours_until_due", "load_time")
    (
        select "activity_id", "user_id", "deal_id", "activity_type", "is_completed", "due_date", "is_overdue", "hours_overdue", "hours_until_due", "load_time"
        from "fact_activities__dbt_tmp205004928969"
    )
  