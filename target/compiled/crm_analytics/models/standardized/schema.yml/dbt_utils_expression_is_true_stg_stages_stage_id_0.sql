



select
    1
from "postgres"."standardized"."stg_stages"

where not(stage_id > 0)

