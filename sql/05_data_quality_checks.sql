USE DATABASE APPLE_SHIPMENT_DB;
USE WAREHOUSE COMPUTE_WH;

-- 1. Raw record count
SELECT COUNT(*) AS raw_record_count
FROM APPLE_SHIPMENT_DB.RAW.RAW_SHIPMENTS;

-- 2. Clean record count
SELECT COUNT(*) AS clean_record_count
FROM APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS;

-- 3. Missing value check
SELECT
    COUNT_IF(destination_region = 'Unknown') AS missing_region_count,
    COUNT_IF(shipping_cost IS NULL) AS missing_shipping_cost_count,
    COUNT_IF(package_weight IS NULL) AS missing_weight_count,
    COUNT_IF(shipment_date IS NULL) AS invalid_shipment_date_count
FROM APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS;

-- 4. Duplicate check
SELECT
    shipment_id,
    COUNT(*) AS duplicate_count
FROM APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS
GROUP BY shipment_id
HAVING COUNT(*) > 1;

-- 5. Carrier performance output
SELECT *
FROM APPLE_SHIPMENT_DB.ANALYTICS.CARRIER_PERFORMANCE_METRICS
ORDER BY delay_rate DESC;