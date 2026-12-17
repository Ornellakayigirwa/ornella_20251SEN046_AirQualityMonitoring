## Phase I - Business Process Modeling

# Air Quality Monitoring PM2.5 

### Selected Business process

PM2.5 hourly reading verification and alert. This process takes the PM2.5 hourly readings that have been recorded by the US Embassy air monitor in Kigali, validates the quality of the reading and stores the validated readings along with its date, time, concentration, AQI, and AQI category. Any reading having status of Missing or Invalid QC is rejected and logged with a reason while Suspect readings are stored with a flag and readings having -999 in AQI or NowCast are stored as "AQI missing". 
If an accepted reading reaches  "Unhealthy for Sensitive Groups" or worse category then an alert is raised.

### Modeling tool
draw.io (diagrams.net), activity diagram following BPMN, with swimlanes.

### Published diagram
View the published diagram from the link: [view the published diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=classic&highlight=0000ff&edit=_blank&layers=1&nav=1&title=Air%20Quality%20Monitoring.drawio&dark=auto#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#%7B%22pageId%22%3A%22e5wBNwaaHvzUpmVuk3fo%22%7D)

**Diagram (PDF copy):** [business_process_diagram.pdf](docs/business_process/business_process_diagram.pdf)

**Supporting explanation:** [business_process_explanation.pdf](docs/business_process/business_process_explanation.pdf)

### Process Definition
**Purpose**. The purpose of this process is to receive the hourly PM2.5 readings measured by the US Embassy monitor in Kigali, check each one, and store the accepted readings with their date and time, concentration, AQI and AQI category. When an accepted reading reaches "Unhealthy for Sensitive Groups" or worse, an alert is sent to an environmental officer at the air quality agency.

**Objectives.**

- Enter every hourly reading that has been approved, along with the date and time, concentration, AQI, AQI category, and QC flag.
- Ignore any readings that have either Missing or Invalid as their QC flag and keep a record of each one with the explanation for why.
- Mark all readings with a Suspect flag as Suspect when entering them and handle them like any other reading.
- Enter readings where AQI and NowCast contain -999 as "AQI missing", enter them, but do not trigger any alert.
- Alert the environmental officer if the AQI category is anything from "Unhealthy for Sensitive Groups" or worse.

**Expected result**. 

The result is a table of checked hourly readings, in which Suspect readings are flagged and readings with no AQI are marked "AQI missing". There is also a rejection log of every Missing or Invalid reading with its reason, and an alert log. The environmental officer is notified of every alert, and the data manager reviews the rejection log.

**Problem addressed** 

There are 9226 hourly readings but not all of them are trustworthy. There are 25 readings that are not Valid (13 Missing,11 suspect, and 1 invalid), there are 30 cells that hold the data -999.12 rows have a blank AQI category so they can't be classifiedAs of today no one checks the arriving readings, thus they can be faulty andunhealthy air can go unnoticed when the AQI is missing.

**Importance**

Fine dust (PM2.5) harms breathing and the heart, and sensitive groups such as children, older adults and people with asthma are affected first. Officers therefore need to know quickly when the air reaches "Unhealthy for Sensitive Groups". Checking every reading means the officer can trust an alert and is not misled by a faulty value. Because rejected and suspect readings are recorded rather than dropped, the agency can also trust its data when it studies how often the air is unhealthy and plans a response.

### Actors and responsibilities

- ***US Embassy monitor***: is responsible for the measurements PM2.5 every hour and sending each reading with 
its AQI, AQI category, and QC status

- ***Database system*** : checks the readings automatically, rejecting and logging bad readings, storing accepted ones
and raising alerts

- ***Environmental officer*** : responsible for receiving alerts and acting on them, for example by warning the
public.

- ***Data manager*** : responsible for reviewing the rejection log and reporting data quality problems.

### Implementation

The implements the database operations needed to support the PM2.5 monitoring process using PL/SQL functions, procedures, a package, cursors, bulk processing, and analytical queries.

Functions and Procedures

The implemented functions check alert eligibility, calculate average PM2.5 concentrations over a date range, and retrieve AQI categories. The procedures raise alerts, log rejected readings, and process eligible measurements in batches.

Package

The package PKG_AQM_OPERATIONS groups alert and rejection operations. It includes public procedures for processing alerts and logging invalid readings, as well as a private helper for validating measurement IDs.

Cursor and Bulk Processing

An explicit cursor retrieves measurements requiring alerts. BULK COLLECT and FORALL process records in batches, while checking for existing alerts to prevent duplicates.

Exception and Transaction Handling

Exception handling provides meaningful error messages for invalid inputs and database errors. COMMIT, ROLLBACK, and SAVEPOINT are used to manage database transactions and protect data integrity.

Analytical Queries

Window functions, including RANK, AVG, LAG, and DENSE_RANK, are used to identify high PM2.5 readings, calculate running averages, compare consecutive readings, and rank measurements within AQI categories.

Testing Results

Testing successfully recorded 14 rejection entries and 5,390 unique alert records. The alert records included both Unhealthy and Unhealthy for Sensitive Groups categories. Functions, procedures, package operations, and bulk processing were tested.

Implementation Limitation

The system records alerts in the database but does not yet send external notifications to environmental officers. Historical Missing and Invalid readings were logged without deleting the original measurements.

### Data activities 

|**Task**     |   **Type**   | **Information involved**|
|-------------|--------------|--------------------------|
|Send reading	|     Create   |	Site, parameter, date and time, NowCast, AQI, AQI category, raw concentration, unit, QC name|
|Check reading	|   Retrieve |The received reading's QC name, raw concentration, AQI and NowCast|
|Reject         |	Create      |	Rejection log entry: date and time, QC name, reason(Missing, invalid)|
|Store reading	|  Create	    |The full reading, with a flag if Suspect|
|Log status	   |  Update	      |The stored reading, with its status set to "AQI missing"|
|Raise alert   | 	Create     |	Alert log entry: date and time, AQI, AQI category, flag|
|Act on alert   |	Retrieve	  |The alert record and the reading behind it |
|Review log	 | Retrieve     |	The rejection log and the readings marked "AQI missing" |

No data is deleted or archived in this process.


---

# Phase II — Data Understanding and Database Design

## Dataset

The project uses hourly PM2.5 measurements from the Kigali US Embassy T640 air quality monitor.

- Dataset: Kigali US Embassy PM2.5 (T640)
- Source: Carnegie Mellon University, KiltHub
- DOI: https://doi.org/10.1184/R1/30442775
- Size: 9,226 records and 14 columns
- Licence: MIT (as stated by the dataset source)
- Dataset card: [`data/dataset_card.md`](data/dataset_card.md)

## Data Quality

The initial inspection identified missing, suspect and invalid quality-control values, 30 cells containing `-999`, and 12 blank AQI categories. These issues were considered during the database design and loading process.

## Normalization and Design

The original wide dataset was analyzed and normalized to reduce duplication and improve data integrity. The design separates site, parameter, AQI category, quality-control status, concentration unit and measurement duration information from the main measurement records.

- Normalization: UNF to 1NF, 2NF and 3NF
- ERD: [`design/erd.png`](design/erd.png)
- Data dictionary: [`design/data_dictionary.md`](design/data_dictionary.md)
- Normalization explanation: [`design/normalization.md`](design/normalization.md)

# Phase III — Oracle Database Setup

The project database was created using Oracle Pluggable Database technology.

- PDB: `MON_20251SEN046_ORNELLA_AQM_DB`
- Administrative user: `ORNELLA_ADMIN`
- Data tablespace: `AQM_DATA`
- Index tablespace: `AQM_IDX`
- Temporary tablespace: `AQM_TEMP`

The setup scripts are located in `database/setup/`.

Run the setup scripts in their numbered order, from `01_create_pdb.sql` through `05_verify.sql`, using the appropriate Oracle administrative connection. Then connect to the project PDB as `ORNELLA_ADMIN` before running the project table, data-loading and PL/SQL scripts.

# Phase IV — Tables, Data Loading and Validation

The relational schema includes the following main entities:

- `SITE`
- `PARAMETER`
- `AQI_CATEGORY`
- `QC_STATUS`
- `CONCENTRATION_UNIT`
- `MEASUREMENT_DURATION`
- `AIR_QUALITY_MEASUREMENT`

Supporting tables include `STG_AIR_QUALITY_RAW`, `REJECTION_LOG` and `ALERT_LOG`.

The data pipeline stages raw values before loading the normalized tables. The loading process converted `-999` values to `NULL` and loaded 9,226 measurement records. The resulting measurement table contains no remaining `-999` values.

Database integrity is enforced through primary keys, foreign keys, unique constraints, check constraints and indexes. The project also includes reporting, summary and read-only views:

- `VW_AIR_QUALITY_REPORT`
- `VW_AIR_QUALITY_SUMMARY`
- `VW_MEASUREMENT_READONLY`

# Phase V — PL/SQL Business Logic and Analytics

PL/SQL implements the business operations for checking PM2.5 readings, handling rejected data and recording eligible alerts.

Implemented functions include:

- `FN_CHECK_ALERT`
- `FN_AVG_PM25`
- `FN_GET_AQI_CATEGORY`

Implemented procedures include:

- `RAISE_ALERT`
- `LOG_REJECTIONS`
- `PRC_BATCH_RAISE_ALERTS`

The package `PKG_AQM_OPERATIONS` groups related alert and rejection operations. Cursor processing, bulk operations and exception and transaction handling support the implementation.

Analytical queries use `RANK`, running `AVG`, `LAG` and `DENSE_RANK` to analyze PM2.5 readings and AQI categories.

Testing produced 5,390 unique alert records and 14 rejection records.

# Phase VI — Security, Rules and Auditing

The security implementation enforces database-level DML restrictions and records attempted operations.

Main components:

- `AQM_DML_AUDIT` — stores DML audit records.
- `AQM_HOLIDAY` — stores configured holiday dates.
- `FN_CHECK_WORKING_DAY` — identifies weekdays, weekends and configured holidays.
- `TRG_AQM_MEASUREMENT_RULES` — enforces DML rules on `AIR_QUALITY_MEASUREMENT`.
- `TRG_ALERT_LOG_BEFORE` and `TRG_ALERT_LOG_AFTER` — enforce rules on `ALERT_LOG`.

Denied DML attempts are written to `AQM_DML_AUDIT` using autonomous transaction logging before the operation is rejected. This allows the audit record to persist even when the attempted operation fails.

Security testing included a denied weekday INSERT, restricted-user permission tests and SQL injection input validation through `PRC_SECURE_MEASUREMENT_LOOKUP`.

The triggers protect the specified tables; they should not be interpreted as restrictions applied automatically to every table in the database.

# Phase VII — Innovation and Integration

The project includes a Python-based interactive dashboard built with Streamlit.

**Technologies:**
- Python 3.13.17
- Streamlit 1.68.0
- python-oracledb 26.2.0
- Pandas
- Oracle Database

The application connects directly to the project PDB and retrieves actual measurement records. It displays measurement totals, PM2.5 statistics, AQI statistics, date-range filtering, a PM2.5 trend chart, an AQI category distribution and a measurement table.

The current dashboard uses read-only SELECT queries. It does not execute database procedures or modify database records. Business rules remain implemented in PL/SQL.

Application source code, dependencies, instructions and screenshots are available in [`innovation/`](innovation/).

# Data Pipeline

The complete pipeline diagram illustrates the flow from the original dataset through data quality checks, Oracle database setup, data loading, PL/SQL business logic, security, the Streamlit innovation and final monitoring results.

- [View the data pipeline diagram](docs/pipeline/data_pipeline.png)
- [Editable Draw.io diagram](docs/pipeline/data_pipeline.drawio)

# Running the Project

1. Review the dataset card and research documentation.
2. Connect to Oracle using an administrative account.
3. Execute the five numbered PDB setup scripts in `database/setup/` in order.
4. Connect to the project PDB as `ORNELLA_ADMIN`.
5. Execute the schema creation and data-loading scripts in their documented order.
6. Execute the PL/SQL functions, procedures and package scripts.
7. Execute the analytical queries and test scripts.
8. Execute the Phase VI trigger and security scripts.
9. Run the Python dashboard using the instructions in [`innovation/README.md`](innovation/README.md).

Use the SQL script headers and phase documentation to identify the execution order for the schema, loading, PL/SQL and security scripts.

# Challenges and Future Improvements

## Challenges

- **Tool accessibility:** Tableau was initially considered, but accessibility limitations led to a switch to Python and Streamlit.
- **Dataset accessibility:** Some initially considered datasets were not freely accessible, so a publicly accessible dataset from Carnegie Mellon's KiltHub repository was selected.
- **Data quality:** Missing, invalid and suspect values required additional cleaning and validation.
- **Database integration:** Connecting the Python dashboard to Oracle required configuring the environment and installing the appropriate database driver.

## Future Improvements

- **Geographical expansion:** Extend the system beyond Kigali to other cities and countries.
- **Broader environmental monitoring:** Support additional environmental indicators and measurement instruments.
- **Advanced monitoring:** Introduce real-time data collection, automated alerts and more detailed reporting.
- **Scalability:** Develop the platform to support multiple monitoring locations while maintaining data quality and reliability.

The long-term goal is to create an adaptable environmental monitoring platform that supports environmental protection and informed decision-making across different locations.

# References

- Carnegie Mellon University, KiltHub. Kigali US Embassy PM2.5 (T640) dataset. https://doi.org/10.1184/R1/30442775
- Oracle Database documentation.
- Streamlit documentation: https://docs.streamlit.io/
- python-oracledb documentation: https://python-oracledb.readthedocs.io/
