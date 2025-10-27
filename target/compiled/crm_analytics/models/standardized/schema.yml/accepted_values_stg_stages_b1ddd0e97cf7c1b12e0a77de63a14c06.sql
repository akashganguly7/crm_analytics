
    
    

with all_values as (

    select
        stage_category as value_field,
        count(*) as n_records

    from "postgres"."standardized"."stg_stages"
    group by stage_category

)

select *
from all_values
where value_field not in (
    'Early Stage','Mid Stage','Late Stage'
)


