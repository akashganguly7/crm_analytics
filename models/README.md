# CRM Analytics - Medallion Architecture

This project follows the medallion architecture pattern with three layers:

## 🥉 Raw Layer (Bronze)
- **Location**: `public` schema in PostgreSQL
- **Purpose**: Raw data as ingested from source systems
- **Tables**: `activity`, `activity_types`, `deal_changes`, `fields`, `stages`, `users`
- **Characteristics**: 
  - Unprocessed data
  - Preserves original format
  - Source of truth for data lineage

## 🥈 Standardized Layer (Silver)
- **Location**: `models/standardized/` directory
- **Schema**: `pipedrive_analytics_standardized`
- **Materialization**: Views
- **Purpose**: Cleaned and standardized data
- **Models**:
  - `stg_activities` - Cleaned activity data with proper data types
  - `stg_deal_changes` - Standardized deal change history
  - `stg_users` - Cleaned user data with parsed names and email domains
  - `stg_stages` - Enhanced stage data with ordering and categorization

## 🥇 Enriched Layer (Gold)
- **Location**: `models/enriched/` directory
- **Schema**: `pipedrive_analytics_enriched`
- **Materialization**: Tables
- **Purpose**: Business-ready data with aggregations and business logic
- **Models**:
  - `dim_users` - User dimension with activity metrics and status
  - `dim_stages` - Stage dimension with activity summaries
  - `fact_activities` - Activity fact table with enriched attributes

## Data Flow
```
Raw Data (Bronze) → Standardized (Silver) → Enriched (Gold)
```

## Naming Conventions
- **Standardized**: `stg_*` prefix
- **Enriched**: `dim_*` for dimensions, `fact_*` for facts
- **Schemas**: Descriptive names with layer suffix
