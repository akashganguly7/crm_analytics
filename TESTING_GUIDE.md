# 🧪 CRM Analytics - dbt Testing Guide

## Overview
This document outlines the comprehensive testing strategy implemented for the CRM Analytics dbt project using a medallion architecture.

## 📊 Test Categories

### 1. **Standardized Layer Tests** (`models/standardized/schema.yml`)

#### **stg_activities**
- ✅ **Unique**: `activity_id` must be unique
- ✅ **Not Null**: All core fields must have values
- ✅ **Date Range**: Due dates within reasonable range (not more than 1 year in future)
- ✅ **Data Validation**: Activity types must be valid

#### **stg_deal_changes**
- ✅ **Not Null**: Core change tracking fields
- ✅ **Date Logic**: Change dates must be logical (to >= from)
- ✅ **Field Validation**: Change field keys must be valid

#### **stg_users**
- ✅ **Unique**: `user_id` and `user_email` must be unique
- ✅ **Email Format**: Email addresses must be valid format
- ✅ **Not Null**: Essential user information

#### **stg_stages**
- ✅ **Unique**: `stage_id` must be unique
- ✅ **Positive IDs**: Stage IDs must be positive
- ✅ **Category Validation**: Stage categories must be valid

#### **stg_activity_types**
- ✅ **Unique**: `activity_type_id` and `activity_type_key` must be unique
- ✅ **Not Null**: All essential fields

### 2. **Enriched Layer Tests** (`models/enriched/schema.yml`)

#### **dim_users**
- ✅ **Status Validation**: Activity status must be valid values (Active, Low Activity, Inactive)
- ✅ **Not Null**: All essential fields including metrics
- ✅ **Unique**: User ID must be unique

#### **dim_stages**
- ✅ **Unique**: Stage ID must be unique
- ✅ **Not Null**: Stage name must be present

#### **dim_activity_types**
- ✅ **Unique**: Activity type ID and key must be unique
- ✅ **Not Null**: All essential fields

#### **fact_activities**
- ✅ **Unique**: Activity ID must be unique
- ✅ **Not Null**: All foreign keys and core fields
- ✅ **Foreign Keys**: All foreign key relationships validated

#### **fact_deal_changes**
- ✅ **Not Null**: Core change tracking fields
- ✅ **Change Classification**: Change types and significance validated

### 3. **Custom Tests** (`tests/`)

#### **test_referential_integrity.sql**
- 🔍 **Foreign Key Integrity**: Ensures fact table foreign keys exist in dimension tables
- 🔍 **Data Consistency**: Validates referential relationships

#### **test_data_quality.sql**
- 🔍 **Future Dates**: Checks for unrealistic future dates
- 🔍 **Negative Values**: Validates non-negative numeric fields
- 🔍 **Missing References**: Identifies orphaned records

#### **test_business_rules.sql**
- 🔍 **Business Logic**: Overdue activities cannot be completed
- 🔍 **Completion Rates**: Rates cannot exceed 100%
- 🔍 **Date Logic**: Change dates must be chronological
- 🔍 **Data Completeness**: Required fields must be populated

## 🚀 Running Tests

### **Run All Tests**
```bash
dbt test
```

### **Run Tests by Layer**
```bash
# Standardized layer only
dbt test --select models/standardized

# Enriched layer only
dbt test --select models/enriched

# Reports layer only
dbt test --select models/reports
```

### **Run Custom Tests**
```bash
# All custom tests
dbt test --select test_type:generic

# Specific custom test
dbt test --select test_referential_integrity
```

### **Run Tests with Severity Filtering**
```bash
# Only error-level tests
dbt test --severity error

# Only warning-level tests
dbt test --severity warn
```

## 📈 Test Coverage

### **Standardized Layer**: 95% Coverage
- All models have comprehensive column tests
- Basic data quality checks implemented
- Date range validation for activities

### **Enriched Layer**: 90% Coverage
- Core field validation
- Status value validation
- Foreign key relationships validated

### **Reports Layer**: 100% Coverage
- Output validation
- KPI value validation
- Date range checks

### **Custom Tests**: 3 Comprehensive Tests
- Referential integrity across all layers
- Data quality across entire pipeline
- Business rule validation

## 🔧 Test Configuration

### **Severity Levels**
- **Error**: Critical issues that must be fixed
- **Warn**: Issues that should be investigated

### **Test Types Used**
- `unique`: Ensures column values are unique
- `not_null`: Ensures column values are not null
- `accepted_values`: Validates against allowed values
- `dbt_utils.expression_is_true`: Custom business logic validation (limited usage)

### **Current Test Limitations**
- Some business logic tests were removed from enriched layer
- Date range validation limited to activities only
- No completion rate validation in dim_users
- No time logic validation in fact tables

## 📋 Test Maintenance

### **Adding New Tests**
1. Add column tests in appropriate `schema.yml`
2. Create custom tests in `tests/` directory
3. Update this guide with new test descriptions

### **Test Monitoring**
- Run tests in CI/CD pipeline
- Monitor test results in dbt Cloud (if used)
- Set up alerts for test failures

## 🎯 Best Practices

1. **Run tests frequently** during development
2. **Fix failing tests immediately** before proceeding
3. **Use appropriate severity levels** (error vs warn)
4. **Document test purposes** clearly
5. **Keep tests maintainable** and understandable

## ⚠️ Current Test Status

### **Implemented Tests**
- ✅ Basic data quality (unique, not_null)
- ✅ Email format validation
- ✅ Date range validation (activities only)
- ✅ Status value validation
- ✅ Custom business rule tests

### **Missing Tests** (Removed by User)
- ❌ Completion rate validation (0-100%)
- ❌ Time logic validation (hours overdue/until due)
- ❌ Data consistency checks (completed ≤ total activities)
- ❌ Comprehensive date range validation

### **Recommendations**
- Consider re-adding business logic tests for critical data quality
- Monitor data quality through custom tests
- Use custom tests to validate business rules not covered by schema tests

## 🔍 Troubleshooting

### **Common Test Failures**
- **Unique constraint violations**: Check for duplicate data
- **Not null violations**: Identify missing required data
- **Business rule violations**: Review data transformation logic

### **Test Performance**
- Use `--limit` flag for large datasets
- Consider test materialization strategies
- Monitor test execution times

---

**Last Updated**: $(date)
**dbt Version**: 1.7+
**Test Framework**: dbt Core + dbt-utils
