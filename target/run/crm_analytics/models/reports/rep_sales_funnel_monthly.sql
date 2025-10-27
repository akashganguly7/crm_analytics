
  
    

  create  table "postgres"."marts"."rep_sales_funnel_monthly__dbt_tmp"
  
  
    as
  
  (
    -- Monthly Sales Funnel Reporting Model
-- This model provides monthly funnel metrics with stage progression and activity tracking

with latest_monthly_deal_stages as (
    -- Get the latest stage for each deal by month from fact_deal_changes
    select month, deal_id, current_stage_name, change_type, change_date_to
from (
    select
        date_trunc('month', change_date_to) as month,
        deal_id,
        dim.stage_name as current_stage_name,
        change_type,
        change_date_to,
        row_number() over (
            partition by deal_id, date_trunc('month', change_date_to)
            order by change_date_to desc
        ) as rn
    from "postgres"."facts"."fact_deal_changes" fact
    join "postgres"."dimensions"."dim_stages" dim 
    on fact.current_change_field_value::int = dim.stage_id::int
    where fact.current_change_field_key = 'stage_id'
) t
where rn = 1
),

monthly_activities as (
    -- Get activity counts by month and type from fact_activities
    select
        date_trunc('month', due_date) as month,
        dim.activity_type_name,
        count(*) as activity_count
    from "postgres"."facts"."fact_activities" fact
    left join "postgres"."dimensions"."dim_activity_types" dim on fact.activity_type = dim.activity_type_key
    where due_date is not null
    group by date_trunc('month', due_date), dim.activity_type_name
),

funnel_metrics as (
    -- Stage-based funnel metrics
    select
        month,
        'Deals in Stage' as kpi_name,
        current_stage_name as funnel_step,
        count(distinct deal_id) as deals_count
    from latest_monthly_deal_stages
    group by month, current_stage_name
),

activity_metrics as (
    -- Activity-based funnel metrics
    select
        month,
        'Activities Completed' as kpi_name,
        activity_type_name as funnel_step,
        activity_count as deals_count
    from monthly_activities
),

combined_metrics as (
    select * from funnel_metrics
    union all
    select * from activity_metrics
),

monthly_totals as (
    -- Calculate total deals per month for context
    select
        month,
        'Total Deals' as kpi_name,
        'Overall' as funnel_step,
        count(distinct deal_id) as deals_count
    from latest_monthly_deal_stages
    group by month
),

final_metrics as (
    select * from combined_metrics
    union all
    select * from monthly_totals
)

select
    month,
    kpi_name,
    funnel_step,
    deals_count
from final_metrics
where funnel_step is not null
order by month desc, 
    case funnel_step
        when 'Step 1: Lead Generation' then 1
        when 'Step 2: Qualified Lead' then 2
        when 'Step 2.1: Sales Call 1' then 2.1
        when 'Step 3: Needs Assessment' then 3
        when 'Step 3.1: Sales Call 2' then 3.1
        when 'Step 4: Proposal/Quote Preparation' then 4
        when 'Step 5: Negotiation' then 5
        when 'Step 6: Closing' then 6
        when 'Step 7: Implementation/Onboarding' then 7
        when 'Step 8: Follow-up/Customer Success' then 8
        when 'Step 9: Renewal/Expansion' then 9
        when 'Overall' then 10
    end
  );
  