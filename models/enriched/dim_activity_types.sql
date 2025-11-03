-- Activity types dimension table
-- This model creates a comprehensive activity types dimension with usage metrics

select * from {{ ref('stg_activity_types') }}
