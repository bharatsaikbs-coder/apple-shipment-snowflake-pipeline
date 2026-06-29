USE DATABASE APPLE_SHIPMENT_DB;
USE SCHEMA ANALYTICS;
USE WAREHOUSE COMPUTE_WH;

TRUNCATE TABLE APPLE_SHIPMENT_DB.ANALYTICS.REGION_DELAY_SUMMARY;

INSERT INTO APPLE_SHIPMENT_DB.ANALYTICS.REGION_DELAY_SUMMARY (
    destination_region,
    total_shipments,
    delayed_shipments,
    delay_rate,
    avg_delay_days,
    total_shipping_cost
)
SELECT
    destination_region,
    COUNT(*) AS total_shipments,
    SUM(delayed_flag) AS delayed_shipments,
    ROUND(SUM(delayed_flag) * 100.0 / NULLIF(COUNT(*), 0), 2) AS delay_rate,
    ROUND(AVG(delay_days), 2) AS avg_delay_days,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost
FROM APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS
GROUP BY destination_region
ORDER BY delay_rate DESC;


TRUNCATE TABLE APPLE_SHIPMENT_DB.ANALYTICS.PRODUCT_SHIPMENT_SUMMARY;

INSERT INTO APPLE_SHIPMENT_DB.ANALYTICS.PRODUCT_SHIPMENT_SUMMARY (
    product_category,
    total_shipments,
    delivered_shipments,
    delayed_shipments,
    returned_shipments,
    lost_shipments,
    damaged_shipments,
    avg_shipping_cost,
    total_shipping_cost
)
SELECT
    product_category,
    COUNT(*) AS total_shipments,
    SUM(CASE WHEN shipment_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_shipments,
    SUM(delayed_flag) AS delayed_shipments,
    SUM(CASE WHEN shipment_status = 'Returned' THEN 1 ELSE 0 END) AS returned_shipments,
    SUM(CASE WHEN shipment_status = 'Lost' THEN 1 ELSE 0 END) AS lost_shipments,
    SUM(CASE WHEN shipment_status = 'Damaged' THEN 1 ELSE 0 END) AS damaged_shipments,
    ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost
FROM APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS
GROUP BY product_category
ORDER BY total_shipments DESC;