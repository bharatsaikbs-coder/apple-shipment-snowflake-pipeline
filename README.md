\# Apple Shipment Snowflake Data Pipeline



\## Project Overview



This project is an end-to-end data engineering pipeline built using Python, Snowflake, and SQL. The project simulates a real-world shipment analytics use case for a company like Apple, where shipment records from multiple carriers are cleaned, transformed, and stored in Snowflake for downstream reporting.



The goal of this project is to analyze carrier performance, shipment delays, regional delivery issues, product-level shipment volume, and overall shipping cost.



\## Business Use Case



Apple ships products such as iPhones, MacBooks, iPads, Apple Watches, AirPods, and accessories across different regions using multiple carriers like FedEx, UPS, DHL, USPS, OnTrac, and Amazon Logistics.



The operations team wants to answer questions such as:



\* Which carrier has the highest delay rate?

\* Which region has the most shipment delays?

\* Which product category has the highest shipment volume?

\* What is the total shipping cost?

\* How many shipments were delayed, returned, lost, or damaged?

\* Which carriers are performing better for on-time delivery?



\## Tech Stack



\* Python

\* Pandas

\* NumPy

\* Snowflake

\* SQL

\* GitHub

\* Power BI-ready analytics tables



\## Project Architecture



```text

Python Data Generation

&#x20;       ↓

Raw CSV File

&#x20;       ↓

Snowflake RAW Layer

&#x20;       ↓

Snowflake STAGING Layer

&#x20;       ↓

Snowflake ANALYTICS Layer

&#x20;       ↓

Reporting / Dashboard

```



\## Dataset



The project uses a generated dataset with 100,000 shipment records.



Main fields include:



\* shipment\_id

\* order\_id

\* product\_category

\* warehouse\_location

\* destination\_region

\* carrier\_name

\* shipment\_date

\* estimated\_delivery\_date

\* actual\_delivery\_date

\* shipment\_status

\* shipping\_cost

\* package\_weight

\* customer\_priority



The dataset also includes realistic dirty data such as missing regions, missing shipping cost, missing package weight, and inconsistent carrier name formatting.



\## Snowflake Data Layers



\### RAW Layer



The RAW layer stores the original shipment data from the CSV file without applying business logic.



Table:



```text

RAW.RAW\_SHIPMENTS

```



\### STAGING Layer



The STAGING layer cleans and standardizes the raw data.



Cleaning steps include:



\* Trimming text fields

\* Standardizing carrier names

\* Handling missing region values

\* Converting date fields

\* Converting numeric fields

\* Removing duplicate shipment records

\* Creating delivery and delay flags



Table:



```text

STAGING.CLEAN\_SHIPMENTS

```



\### ANALYTICS Layer



The ANALYTICS layer stores reporting-ready summary tables.



Tables:



```text

ANALYTICS.CARRIER\_PERFORMANCE\_METRICS

ANALYTICS.REGION\_DELAY\_SUMMARY

ANALYTICS.PRODUCT\_SHIPMENT\_SUMMARY

```



\## Key Metrics Created



\### Carrier Performance Metrics



\* Total shipments

\* Delivered shipments

\* On-time shipments

\* Delayed shipments

\* Returned shipments

\* Lost shipments

\* Damaged shipments

\* On-time delivery rate

\* Delay rate

\* Average delivery days

\* Average delay days

\* Total shipping cost

\* Average shipping cost



\### Region Delay Summary



\* Destination region

\* Total shipments

\* Delayed shipments

\* Delay rate

\* Average delay days

\* Total shipping cost



\### Product Shipment Summary



\* Product category

\* Total shipments

\* Delivered shipments

\* Delayed shipments

\* Returned shipments

\* Lost shipments

\* Damaged shipments

\* Average shipping cost

\* Total shipping cost



\## Project Folder Structure



```text

apple-shipment-snowflake-pipeline/

│

├── data/

│   └── raw\_shipments\_100k.csv

│

├── sql/

│   ├── 01\_create\_tables.sql

│   ├── 03\_transform\_shipments.sql

│   ├── 04\_carrier\_metrics.sql

│   ├── 05\_data\_quality\_checks.sql

│   └── 06\_region\_product\_metrics.sql

│

├── src/

│   └── generate\_shipments.py

│

├── outputs/

│

├── README.md

└── requirements.txt

```



\## How to Run This Project



\### 1. Install Python packages



```bash

pip install -r requirements.txt

```



\### 2. Generate shipment data



```bash

python src/generate\_shipments.py

```



This creates:



```text

data/raw\_shipments\_100k.csv

```



\### 3. Create Snowflake objects



Run the SQL script:



```text

sql/01\_create\_tables.sql

```



This creates the database, schemas, warehouse, and tables.



\### 4. Load CSV into Snowflake



Upload the CSV file into Snowflake and load it into:



```text

APPLE\_SHIPMENT\_DB.RAW.RAW\_SHIPMENTS

```



\### 5. Transform raw data



Run:



```text

sql/03\_transform\_shipments.sql

```



This loads cleaned data into:



```text

APPLE\_SHIPMENT\_DB.STAGING.CLEAN\_SHIPMENTS

```



\### 6. Build carrier metrics



Run:



```text

sql/04\_carrier\_metrics.sql

```



This creates carrier-level reporting metrics.



\### 7. Run data quality checks



Run:



```text

sql/05\_data\_quality\_checks.sql

```



This validates raw count, clean count, missing values, and duplicate records.



\### 8. Build region and product metrics



Run:



```text

sql/06\_region\_product\_metrics.sql

```



This creates region-level and product-level summary tables.



\## Data Quality Checks



The project includes checks for:



\* Raw record count

\* Clean record count

\* Missing destination region

\* Missing shipping cost

\* Missing package weight

\* Invalid shipment dates

\* Duplicate shipment IDs



\## Final Output Tables



The final reporting tables are:



```text

APPLE\_SHIPMENT\_DB.ANALYTICS.CARRIER\_PERFORMANCE\_METRICS

APPLE\_SHIPMENT\_DB.ANALYTICS.REGION\_DELAY\_SUMMARY

APPLE\_SHIPMENT\_DB.ANALYTICS.PRODUCT\_SHIPMENT\_SUMMARY

```



These tables can be connected to Power BI, Tableau, or any reporting tool.



\## Business Outcome



This pipeline helps logistics and operations teams identify carrier delays, regional shipment issues, product shipment trends, and shipping cost patterns. It provides clean, reporting-ready data for decision-making and dashboarding.



\## Skills Demonstrated



\* Python data generation

\* Data cleaning with SQL

\* Snowflake database design

\* Raw, staging, and analytics layer modeling

\* Data quality validation

\* Aggregation and business metric creation

\* GitHub project documentation

\* Data engineering pipeline development



