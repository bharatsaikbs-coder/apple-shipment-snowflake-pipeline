CREATE DATABASE IF NOT EXISTS APPLE_SHIPMENT_DB;

CREATE SCHEMA IF NOT EXISTS APPLE_SHIPMENT_DB.RAW;
CREATE SCHEMA IF NOT EXISTS APPLE_SHIPMENT_DB.STAGING;
CREATE SCHEMA IF NOT EXISTS APPLE_SHIPMENT_DB.ANALYTICS;

CREATE WAREHOUSE IF NOT EXISTS APPLE_PIPELINE_WH
WITH
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE;

USE DATABASE APPLE_SHIPMENT_DB;
USE WAREHOUSE APPLE_PIPELINE_WH;

CREATE OR REPLACE TABLE RAW.RAW_SHIPMENTS (
    shipment_id STRING,
    order_id STRING,
    product_category STRING,
    warehouse_location STRING,
    destination_region STRING,
    carrier_name STRING,
    shipment_date STRING,
    estimated_delivery_date STRING,
    actual_delivery_date STRING,
    shipment_status STRING,
    shipping_cost STRING,
    package_weight STRING,
    customer_priority STRING
);

CREATE OR REPLACE TABLE STAGING.CLEAN_SHIPMENTS (
    shipment_id STRING,
    order_id STRING,
    product_category STRING,
    warehouse_location STRING,
    destination_region STRING,
    carrier_name STRING,
    shipment_date DATE,
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipment_status STRING,
    shipping_cost NUMBER(10,2),
    package_weight NUMBER(10,2),
    customer_priority STRING,
    delivery_days NUMBER,
    delay_days NUMBER,
    on_time_flag NUMBER,
    delayed_flag NUMBER,
    load_timestamp TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE ANALYTICS.CARRIER_PERFORMANCE_METRICS (
    carrier_name STRING,
    total_shipments NUMBER,
    delivered_shipments NUMBER,
    on_time_shipments NUMBER,
    delayed_shipments NUMBER,
    returned_shipments NUMBER,
    lost_shipments NUMBER,
    damaged_shipments NUMBER,
    on_time_rate NUMBER(6,2),
    delay_rate NUMBER(6,2),
    avg_delivery_days NUMBER(10,2),
    avg_delay_days NUMBER(10,2),
    total_shipping_cost NUMBER(14,2),
    avg_shipping_cost NUMBER(10,2),
    created_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);