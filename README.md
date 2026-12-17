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



