USE DATABASE APPLE_SHIPMENT_DB;
USE SCHEMA ANALYTICS;
USE WAREHOUSE COMPUTE_WH;

TRUNCATE TABLE APPLE_SHIPMENT_DB.ANALYTICS.CARRIER_PERFORMANCE_METRICS;

INSERT INTO APPLE_SHIPMENT_DB.ANALYTICS.CARRIER_PERFORMANCE_METRICS (
    carrier_name,
    total_shipments,
    delivered_shipments,
    on_time_shipments,
    delayed_shipments,
    returned_shipments,
    lost_shipments,
    damaged_shipments,
    on_time_rate,
    delay_rate,
    avg_delivery_days,
    avg_delay_days,
    total_shipping_cost,
    avg_shipping_cost
)
SELECT
    carrier_name,
    COUNT(*) AS total_shipments,

    SUM(CASE WHEN shipment_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_shipments,
    SUM(on_time_flag) AS on_time_shipments,
    SUM(delayed_flag) AS delayed_shipments,

    SUM(CASE WHEN shipment_status = 'Returned' THEN 1 ELSE 0 END) AS returned_shipments,
    SUM(CASE WHEN shipment_status = 'Lost' THEN 1 ELSE 0 END) AS lost_shipments,
    SUM(CASE WHEN shipment_status = 'Damaged' THEN 1 ELSE 0 END) AS damaged_shipments,

    ROUND(SUM(on_time_flag) * 100.0 / NULLIF(COUNT(*), 0), 2) AS on_time_rate,
    ROUND(SUM(delayed_flag) * 100.0 / NULLIF(COUNT(*), 0), 2) AS delay_rate,

    ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
    ROUND(AVG(delay_days), 2) AS avg_delay_days,

    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost,
    ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost

FROM APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS
GROUP BY carrier_name
ORDER BY delay_rate DESC;