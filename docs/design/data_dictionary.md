# Data Dictionary — Kigali US Embassy PM2.5 Monitoring System

## 1. Introduction

This data dictionary explains the entities, attributes, keys, and constraints used in the proposed relational database of the Kigali US Embassy PM2.5 Air Quality Monitoring System.

The database is designed to store hourly air-quality data while reducing unnecessary data redundancy.

## 2. SITE

**Purpose:** Stores information about air-quality monitoring locations.

| Column | Description | Required | Unique |
|---|---|---|---|
| Site_ID (PK) | Unique identifier for a monitoring site. | Yes | Yes |
| Site_Name | Name of the monitoring location. | Yes | Yes |

## 3. PARAMETER

**Purpose:** Stores the pollutants or parameters being monitored.

| Column | Description | Required | Unique |
|---|---|---|---|
| Parameter_ID (PK) | Unique identifier for a monitored parameter. | Yes | Yes |
| Parameter_Name | Name of the monitored pollutant or parameter. | Yes | Yes |

## 4. AQI_CATEGORY

**Purpose:** Stores Air Quality Index classification categories.

| Column | Description | Required | Unique |
|---|---|---|---|
| AQI_Category_ID (PK) | Unique identifier for an AQI category. | Yes | Yes |
| Category_Name | Describes the air-quality classification. | Yes | Yes |

The source dataset contains Good, Moderate, Unhealthy for Sensitive Groups and Unhealthy.

## 5. QC_STATUS

**Purpose:** Stores the quality-control classifications assigned to measurements.

| Column | Description | Required | Unique |
|---|---|---|---|
| QC_Status_ID (PK) | Unique identifier for a quality-control status. | Yes | Yes |
| QC_Name | Name of the quality-control classification. | Yes | Yes |

The source dataset contains Valid, Missing, Suspect and Invalid.

## 6. CONCENTRATION_UNIT

**Purpose:** Stores the units used to express pollutant concentrations.

| Column | Description | Required | Unique |
|---|---|---|---|
| Unit_ID (PK) | Unique identifier for a concentration unit. | Yes | Yes |
| Unit_Name | Name or abbreviation of the concentration unit. | Yes | Yes |

The source dataset contains UG/M3.

## 7. MEASUREMENT_DURATION

**Purpose:** Stores the duration associated with an air-quality measurement.

| Column | Description | Required | Unique |
|---|---|---|---|
| Duration_ID (PK) | Unique identifier for a measurement duration. | Yes | Yes |
| Duration_Name | Description of the measurement duration. | Yes | Yes |

The source dataset contains 1 Hr.

## 8. AIR_QUALITY_MEASUREMENT

**Purpose:** Stores hourly PM2.5 observations and references the related entities.

| Column | Description | Required | Unique |
|---|---|---|---|
| Measurement_ID (PK) | Unique identifier for each observation. | Yes | Yes |
| Site_ID (FK) | References the SITE table. | Yes | No |
| Parameter_ID (FK) | References the PARAMETER table. | Yes | No |
| AQI_Category_ID (FK) | References the AQI_CATEGORY table. | No | No |
| QC_Status_ID (FK) | References the QC_STATUS table. | Yes | No |
| Unit_ID (FK) | References the CONCENTRATION_UNIT table. | Yes | No |
| Duration_ID (FK) | References the MEASUREMENT_DURATION table. | Yes | No |
| Measurement_DateTime | Date and local time when the observation was recorded. | Yes | No |
| NowCast_Conc | NowCast PM2.5 concentration. | Yes* | No |
| AQI | Air Quality Index value. | Yes* | No |
| Raw_Conc | Original PM2.5 concentration measurement. | Yes* | No |

*The original dataset uses -999 as a special missing-value code in some measurement fields. These values will be reviewed during Phase IV. The source fields are populated, but the special codes do not represent genuine measurements.*

## 9. Key Constraints and Relationships

### 9.1 Primary and Foreign Key Constraints

- Primary keys uniquely identify records in their respective tables.
- Foreign keys maintain relationships between AIR_QUALITY_MEASUREMENT and its reference tables.
- The combination of Site_ID, Parameter_ID and Measurement_DateTime must be unique for each observation. This is a combined UNIQUE constraint, not three separate unique constraints.
- AQI_Category_ID allows NULL because some source records have missing AQI categories.
- Reference table names must be unique to avoid duplicate lookup entries.

### 9.2 Relationships, Cardinality and Optionality

| Relationship | Cardinality | Optionality |
|---|---|---|
| SITE to AIR_QUALITY_MEASUREMENT | One-to-Many (1:M) | A site can have zero or many measurements; each measurement must belong to one site. |
| PARAMETER to AIR_QUALITY_MEASUREMENT | One-to-Many (1:M) | A parameter can have zero or many measurements; each measurement must reference one parameter. |
| AQI_CATEGORY to AIR_QUALITY_MEASUREMENT | One-to-Many (1:M) | A category can be associated with zero or many measurements; a measurement may have zero or one category. |
| QC_STATUS to AIR_QUALITY_MEASUREMENT | One-to-Many (1:M) | A QC status can be associated with zero or many measurements; each measurement must have one QC status. |
| CONCENTRATION_UNIT to AIR_QUALITY_MEASUREMENT | One-to-Many (1:M) | A unit can be used in zero or many measurements; each measurement must reference one unit. |
| MEASUREMENT_DURATION to AIR_QUALITY_MEASUREMENT | One-to-Many (1:M) | A duration can be associated with zero or many measurements; each measurement must reference one duration. |

## 10. Design Notes

There are seven proposed related tables in the database. SITE, PARAMETER, AQI_CATEGORY, QC_STATUS, CONCENTRATION_UNIT and MEASUREMENT_DURATION hold descriptive information independently, whereas AIR_QUALITY_MEASUREMENT holds the actual measurement data.

The separate definition of units and durations allows for more flexibility in future datasets, even though the present source file holds only one distinct value in each of these.

Year, Month, Day and Hour attributes from the original dataset are not included as separate stored attributes since they can be derived from Measurement_DateTime.

The combination of Site_ID, Parameter_ID and Measurement_DateTime was verified against the supplied dataset and uniquely identifies all 9,226 observations.

Oracle data types and sizes will be defined in Phase IV.