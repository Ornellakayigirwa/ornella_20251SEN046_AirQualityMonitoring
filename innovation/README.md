# Air Quality Monitoring System — Innovation

## 1. Overview

The Air Quality Monitoring System is a Python-based dashboard developed to support the monitoring and analysis of PM2.5 air quality measurements in Kigali, Rwanda.

The application connects directly to the Oracle database created for this project and displays actual measurement records. It is not a static demonstration or mockup.

## 2. Technologies Used

- Python 3.13.17
- Streamlit 1.68.0
- python-oracledb 26.2.0
- Pandas
- Oracle Database

## 3. Main Features

- Connection to the project's Oracle PDB.
- Display of total PM2.5 measurement records.
- Average and maximum PM2.5 concentration.
- Average AQI.
- Date-range filtering.
- PM2.5 concentration trend visualization.
- AQI category distribution using database category IDs.
- Measurement records displayed in a table.

## 4. Database Connection

The application connects to the Oracle database using the Python Oracle Database driver.

The connection uses the following configuration:

- Host: localhost
- Port: 1521
- Service name: mon_20251sen046_ornella_aqm_db
- Database user: ORNELLA_ADMIN

The database password is entered through the application's password field and is not stored in the source code.

The application currently performs read-only data retrieval.

## 5. Installation

Ensure Python 3.13 or a compatible version is installed.

Install the required packages:

```bash
py -3.13 -m pip install -r requirements.txt
```

## 6. Running the Application

Open Command Prompt and navigate to the application directory:

```bash
cd /d C:\Users\hp\Desktop\AQM_Innovation
```

Start the dashboard:

```bash
py -3.13 -m streamlit run app.py
```

Open the local URL displayed in the terminal, enter the Oracle database connection details, and click **Connect to Oracle**.

## 7. Security Considerations

- Database credentials are entered at runtime.
- Passwords are not hardcoded in the application.
- The current dashboard retrieves data without performing database modifications.
- Business rules and database restrictions remain implemented in Oracle PL/SQL.

## 8. Current Verification

The application successfully connected to the Oracle PDB and retrieved 9,226 records from the AIR_QUALITY_MEASUREMENT table during testing.

The dashboard displays database-derived statistics, charts, date filters, and measurement records.

## 9. Limitations and Future Improvements

- Display AQI category names instead of category IDs.
- Add additional air quality filters and reporting features.
- Improve dashboard visual design.
- Expand analytical visualizations and reporting capabilities.
- Add further database-backed alert summaries.

---

**Project:** Air Quality Monitoring System  
**Student:** Ornella Kayigirwa  
**Student ID:** 20251SEN046  
**Group:** I