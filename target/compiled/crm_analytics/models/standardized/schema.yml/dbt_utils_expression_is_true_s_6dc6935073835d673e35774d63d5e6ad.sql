



select
    1
from "postgres"."standardized"."stg_users"

where not(user_email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')

