



select
    1
from "postgres"."standardized"."stg_activities"

where not(due_date <= current_date + interval '1 year')

