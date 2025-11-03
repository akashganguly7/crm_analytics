-- Stages dimension lookup table
-- Simple lookup table for stage information

with stages as (
    select * from {{ ref('stg_stages') }}
)

select
    stage_id,
    stage_name
from stages
