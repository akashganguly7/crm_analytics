



select
    1
from "postgres"."standardized"."stg_deal_changes"

where not(change_date_to >= change_date_from or change_date_from is null)

