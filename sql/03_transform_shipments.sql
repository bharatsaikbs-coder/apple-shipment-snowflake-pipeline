USE DATABASE APPLE_SHIPMENT_DB;
USE SCHEMA STAGING;
USE WAREHOUSE COMPUTE_WH;

TRUNCATE TABLE APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS;

INSERT INTO APPLE_SHIPMENT_DB.STAGING.CLEAN_SHIPMENTS (
    shipment_id,
    order_id,
    product_category,
    warehouse_location,
    destination_region,
    carrier_name,
    shipment_date,
    estimated_delivery_date,
    actual_delivery_date,
    shipment_status,
    shipping_cost,
    package_weight,
    customer_priority,
    delivery_days,
    delay_days,
    on_time_flag,
    delayed_flag
)
SELECT
    TRIM(shipment_id) AS shipment_id,
    TRIM(order_id) AS order_id,
    INITCAP(TRIM(product_category)) AS product_category,
    INITCAP(TRIM(warehouse_location)) AS warehouse_location,
    COALESCE(NULLIF(INITCAP(TRIM(destination_region)), ''), 'Unknown') AS destination_region,
    INITCAP(TRIM(carrier_name)) AS carrier_name,
    TRY_TO_DATE(shipment_date) AS shipment_date,
    TRY_TO_DATE(estimated_delivery_date) AS estimated_delivery_date,
    TRY_TO_DATE(NULLIF(actual_delivery_date, '')) AS actual_delivery_date,
    INITCAP(TRIM(shipment_status)) AS shipment_status,
    TRY_TO_NUMBER(NULLIF(shipping_cost, ''), 10, 2) AS shipping_cost,
    TRY_TO_NUMBER(NULLIF(package_weight, ''), 10, 2) AS package_weight,
    INITCAP(TRIM(customer_priority)) AS customer_priority,

    CASE
        WHEN TRY_TO_DATE(NULLIF(actual_delivery_date, '')) IS NOT NULL
        THEN DATEDIFF(day, TRY_TO_DATE(shipment_date), TRY_TO_DATE(NULLIF(actual_delivery_date, '')))
        ELSE NULL
    END AS delivery_days,

    CASE
        WHEN TRY_TO_DATE(NULLIF(actual_delivery_date, '')) > TRY_TO_DATE(estimated_delivery_date)
        THEN DATEDIFF(day, TRY_TO_DATE(estimated_delivery_date), TRY_TO_DATE(NULLIF(actual_delivery_date, '')))
        ELSE 0
    END AS delay_days,

    CASE
        WHEN TRY_TO_DATE(NULLIF(actual_delivery_date, '')) <= TRY_TO_DATE(estimated_delivery_date)
             AND INITCAP(TRIM(shipment_status)) = 'Delivered'
        THEN 1 ELSE 0
    END AS on_time_flag,

    CASE
        WHEN TRY_TO_DATE(NULLIF(actual_delivery_date, '')) > TRY_TO_DATE(estimated_delivery_date)
             OR INITCAP(TRIM(shipment_status)) = 'Delayed'
        THEN 1 ELSE 0
    END AS delayed_flag

FROM APPLE_SHIPMENT_DB.RAW.RAW_SHIPMENTS
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY shipment_id
    ORDER BY shipment_id
) = 1;