
-- ============================================================
-- TASK 3 ACTIVITY 2
-- INVENTORY ANALYSIS SQL SCRIPTS
-- Database: PostgreSQL
-- ============================================================

-- 1. Create analysis schema
CREATE SCHEMA IF NOT EXISTS inventory_analysis;

SET search_path TO inventory_analysis, public;


-- 2. Create raw discrepancy table
CREATE TABLE IF NOT EXISTS warehouse_discrepancy_logs (
    discrepancy_log_id VARCHAR(50),
    sku_number VARCHAR(50),
    route_exception_id VARCHAR(100),
    wms_recorded_quantity NUMERIC(18,2),
    physical_counted_quantity NUMERIC(18,2),
    discrepancy_variance_units NUMERIC(18,2),
    warehouse_zone_identifier VARCHAR(100),
    inventory_classification VARCHAR(100),
    discrepancy_reason_code VARCHAR(100),
    reconciliation_status VARCHAR(100),
    audit_severity_level VARCHAR(50),
    report_submission_timestamp TIMESTAMP,
    last_modified_date TIMESTAMP,
    investigator_contact_email VARCHAR(255),
    unit_value_eur NUMERIC(18,2),
    total_financial_impact NUMERIC(18,2),
    reconciliation_delay_days INTEGER,
    is_high_value_asset VARCHAR(10),
    requires_qa_inspection VARCHAR(10),
    location_aisle_code VARCHAR(100),
    warehouse_facility_id VARCHAR(100),
    error_confidence_score NUMERIC(8,2),
    shift_supervisor_id VARCHAR(100),
    system_integration_protocol VARCHAR(100),
    internal_comments TEXT
);


-- 3. Import discrepancy CSV using psql
-- Run this command in the PostgreSQL psql terminal.
-- The CSV must be in the project folder.

-- \copy inventory_analysis.warehouse_discrepancy_logs
-- FROM 'C:/Users/sisir/OneDrive/Documents/Phase1_Task3_Activity2/warehouse_stock_discrepancy_logs.csv'
-- WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');


-- 4. Calculate corrected stock variance
-- Negative variance = shortage.
-- Positive variance = surplus.

CREATE OR REPLACE VIEW discrepancy_variance_analysis AS
SELECT
    discrepancy_log_id,
    sku_number,
    wms_recorded_quantity,
    physical_counted_quantity,
    discrepancy_variance_units AS supplied_variance_units,

    physical_counted_quantity - wms_recorded_quantity
        AS calculated_variance_units,

    CASE
        WHEN physical_counted_quantity - wms_recorded_quantity < 0
            THEN 'Shortage'
        WHEN physical_counted_quantity - wms_recorded_quantity > 0
            THEN 'Surplus'
        ELSE 'No Variance'
    END AS variance_direction,

    CASE
        WHEN ABS(
            discrepancy_variance_units
            - (physical_counted_quantity - wms_recorded_quantity)
        ) > 0.01
        THEN TRUE
        ELSE FALSE
    END AS variance_field_mismatch,

    unit_value_eur,
    total_financial_impact AS supplied_financial_impact,

    (physical_counted_quantity - wms_recorded_quantity)
        * unit_value_eur
        AS provisional_calculated_financial_impact_eur,

    discrepancy_reason_code,
    reconciliation_status,
    audit_severity_level,
    reconciliation_delay_days

FROM warehouse_discrepancy_logs;


-- 5. Overall variance summary
SELECT
    COUNT(*) AS total_discrepancy_records,

    COUNT(*) FILTER (
        WHERE calculated_variance_units < 0
    ) AS shortage_records,

    COUNT(*) FILTER (
        WHERE calculated_variance_units > 0
    ) AS surplus_records,

    COUNT(*) FILTER (
        WHERE calculated_variance_units = 0
    ) AS zero_variance_records,

    COUNT(*) FILTER (
        WHERE variance_field_mismatch = TRUE
    ) AS supplied_variance_mismatches,

    ROUND(AVG(calculated_variance_units), 2)
        AS average_calculated_variance_units

FROM discrepancy_variance_analysis;


-- 6. SKU-level discrepancy summary
CREATE OR REPLACE VIEW sku_discrepancy_summary AS
SELECT
    UPPER(TRIM(sku_number)) AS sku_clean,

    COUNT(*) AS discrepancy_event_count,

    COUNT(*) FILTER (
        WHERE calculated_variance_units < 0
    ) AS shortage_event_count,

    COUNT(*) FILTER (
        WHERE calculated_variance_units > 0
    ) AS surplus_event_count,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE calculated_variance_units < 0
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS shortage_event_rate_pct,

    ROUND(AVG(calculated_variance_units), 2)
        AS average_variance_units,

    SUM(
        GREATEST(-calculated_variance_units, 0)
    ) AS total_shortage_event_units,

    SUM(
        GREATEST(calculated_variance_units, 0)
    ) AS total_surplus_event_units,

    ROUND(AVG(error_confidence_score), 2)
        AS average_error_confidence,

    ROUND(AVG(reconciliation_delay_days), 2)
        AS average_reconciliation_delay_days,

    COUNT(*) FILTER (
        WHERE is_high_value_asset = 'Yes'
    ) AS high_value_asset_events,

    COUNT(*) FILTER (
        WHERE requires_qa_inspection = 'Yes'
    ) AS qa_inspection_events

FROM discrepancy_variance_analysis d
JOIN warehouse_discrepancy_logs w
    USING (discrepancy_log_id)
GROUP BY UPPER(TRIM(sku_number));


-- 7. Discrepancy reason analysis
SELECT
    discrepancy_reason_code,
    COUNT(*) AS event_count,
    ROUND(AVG(calculated_variance_units), 2)
        AS average_variance_units
FROM discrepancy_variance_analysis
GROUP BY discrepancy_reason_code
ORDER BY event_count DESC;


-- 8. Reconciliation status analysis
SELECT
    reconciliation_status,
    COUNT(*) AS record_count,
    ROUND(AVG(reconciliation_delay_days), 2)
        AS average_delay_days
FROM warehouse_discrepancy_logs
GROUP BY reconciliation_status
ORDER BY record_count DESC;


-- 9. Audit severity analysis
SELECT
    audit_severity_level,
    COUNT(*) AS record_count
FROM warehouse_discrepancy_logs
GROUP BY audit_severity_level
ORDER BY record_count DESC;


-- 10. Financial impact validation
-- Calculated amounts are provisional and require business validation.

SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE ABS(
            total_financial_impact
            - (
                (physical_counted_quantity - wms_recorded_quantity)
                * unit_value_eur
            )
        ) > 0.01
    ) AS financial_impact_mismatches,

    ROUND(
        SUM(
            (physical_counted_quantity - wms_recorded_quantity)
            * unit_value_eur
        ),
        2
    ) AS provisional_calculated_impact_eur

FROM warehouse_discrepancy_logs;


-- 11. Create inventory model table
-- Export the original workbook's Detail sheet as:
-- Inventory Model Detail.csv
-- Save it in the project folder before using the import command.

CREATE TABLE IF NOT EXISTS inventory_model_detail (
    sku_identifier VARCHAR(50),
    inventory_log_link_id VARCHAR(100),
    supplier_order_link_id VARCHAR(100),
    safety_stock_quantity_units NUMERIC(18,2),
    reorder_point_threshold NUMERIC(18,2),
    lead_time_volatility_index NUMERIC(12,4),
    annual_demand_forecast_units NUMERIC(18,2),
    stock_replenishment_cycle_days NUMERIC(12,2),
    inventory_classification_tier VARCHAR(100),
    warehouse_storage_temperature_zone VARCHAR(100),
    supplier_service_reliability_pct NUMERIC(8,2),
    safety_stock_currency_valuation_eur NUMERIC(18,2),
    model_optimization_status VARCHAR(100),
    last_parameter_adjustment_timestamp TIMESTAMP,
    is_critical_supply_chain_item VARCHAR(10),
    procurement_analyst_email VARCHAR(255),
    stock_turnover_ratio NUMERIC(12,4),
    replenishment_lead_time_days NUMERIC(12,2),
    demand_variability_coefficient NUMERIC(12,4),
    storage_utilization_priority VARCHAR(100),
    transport_mode_primary VARCHAR(100),
    safety_stock_model_version VARCHAR(100),
    inventory_discrepancy_log_url TEXT,
    business_region_origin VARCHAR(100),
    seasonal_demand_adjustment_flag VARCHAR(20)
);


-- Import command for the model Detail CSV.
-- Uncomment and run after exporting the Detail sheet.

-- \copy inventory_analysis.inventory_model_detail
-- FROM 'C:/Users/sisir/OneDrive/Documents/Phase1_Task3_Activity2/Inventory Model Detail.csv'
-- WITH (FORMAT CSV, HEADER TRUE, ENCODING 'UTF8');


-- 12. Model duplicate SKU check
SELECT
    UPPER(TRIM(sku_identifier)) AS sku_clean,
    COUNT(*) AS model_record_count
FROM inventory_model_detail
GROUP BY UPPER(TRIM(sku_identifier))
HAVING COUNT(*) > 1
ORDER BY model_record_count DESC;


-- 13. Model parameter validation
SELECT
    UPPER(TRIM(sku_identifier)) AS sku_clean,
    safety_stock_quantity_units,
    reorder_point_threshold,
    replenishment_lead_time_days,
    demand_variability_coefficient,
    supplier_service_reliability_pct,
    model_optimization_status,

    CASE
        WHEN reorder_point_threshold < safety_stock_quantity_units
            THEN TRUE
        ELSE FALSE
    END AS reorder_below_safety_stock,

    CASE
        WHEN replenishment_lead_time_days IS NULL
          OR replenishment_lead_time_days <= 0
            THEN TRUE
        ELSE FALSE
    END AS invalid_lead_time,

    CASE
        WHEN demand_variability_coefficient IS NULL
            THEN TRUE
        ELSE FALSE
    END AS missing_demand_variability,

    CASE
        WHEN model_optimization_status <> 'Active-Optimized'
            THEN TRUE
        ELSE FALSE
    END AS unapproved_model_status

FROM inventory_model_detail;


-- 14. Compare discrepancy and model SKU coverage
SELECT
    COUNT(DISTINCT UPPER(TRIM(d.sku_number)))
        AS distinct_discrepancy_skus,

    COUNT(DISTINCT UPPER(TRIM(m.sku_identifier)))
        AS distinct_model_skus,

    COUNT(DISTINCT UPPER(TRIM(d.sku_number)))
        FILTER (
            WHERE m.sku_identifier IS NOT NULL
        ) AS matched_skus

FROM warehouse_discrepancy_logs d
LEFT JOIN inventory_model_detail m
    ON UPPER(TRIM(d.sku_number))
       = UPPER(TRIM(m.sku_identifier));


-- 15. Important interpretation notes
-- Historical discrepancy event quantities must not be treated as
-- current inventory balances.
--
-- The supplied variance field is unreliable. Use the independently
-- calculated physical-count-minus-WMS variance.
--
-- The supplied financial impact field requires validation.
-- The calculated financial impact is provisional only.
--
-- SKU matching supports aggregated analysis but does not prove that
-- individual discrepancy log IDs map correctly to model log links.
--
-- Missing lead-time volatility, invalid lead times, duplicate SKUs
-- and non-approved model statuses require investigation.
--
-- Do not automatically adjust safety-stock quantities using these
-- results. Changes require validated demand, lead-time and service-level
-- assumptions and approval by the inventory planning team.
-- ============================================================
