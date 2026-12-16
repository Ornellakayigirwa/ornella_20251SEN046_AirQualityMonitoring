# Normalization: Kigali US Embassy PM2.5 (T640)

All sample rows below are real rows from `data/raw/Kigali_US_Emabassy_PM2_5_T640.csv`. The IDs (M1, 1, 2...) are examples; real IDs are assigned in Phase IV.

## UNF: the raw file

One wide table with 14 columns and 9,226 rows. Descriptive text repeats on every row, and the date is stored twice (as text and as four separate columns).

| Site | Parameter | Date (LT) | Year | Month | Day | Hour | NowCast Conc. | AQI | AQI Category | Raw Conc. | Conc. Unit | Duration | QC Name |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Kigali | PM2.5 - Principal | 1/1/2023 01:00 | 2023 | 1 | 1 | 1 | 45.8 | 126 | Unhealthy for Sensitive Groups | 46.7 | UG/M3 | 1 Hr | Valid |
| Kigali | PM2.5 - Principal | 1/1/2023 04:00 | 2023 | 1 | 1 | 4 | 35.3 | 100 | Moderate | 28.5 | UG/M3 | 1 Hr | Valid |
| Kigali | PM2.5 - Principal | 1/2/2023 01:00 | 2023 | 1 | 2 | 1 | 58.7 | 153 | Unhealthy | 63.4 | UG/M3 | 1 Hr | Valid |
| Kigali | PM2.5 - Principal | 9/4/2023 01:00 | 2023 | 9 | 4 | 1 | 78.2 | 163 | Unhealthy | 76.7 | UG/M3 | 1 Hr | Suspect |
| Kigali | PM2.5 - Principal | 2/27/2023 16:00 | 2023 | 2 | 27 | 16 | -999 | -999 | (blank) | 23.6 | UG/M3 | 1 Hr | Valid |

## 1NF

**Result:** the table is already in 1NF. Every cell holds one value, and there are no repeating groups, so nothing needed to be split.

**Key:** one row is one hourly reading, identified by (Site, Parameter, Date (LT)). The file has no duplicate timestamps, so this combination is unique. The rows are the same as in UNF.

## 2NF

**Dependency removed (partial dependency):** Year, Month, Day and Hour depend only on Date (LT), which is part of the key, not on the whole key. They are removed, because they can be calculated from the date and time.

**Dependency removed (composite key):** the composite key (Site, Parameter, Date (LT)) is replaced by one key, Measurement_ID, so every remaining column depends on the whole key.

| Measurement_ID | Site | Parameter | Date (LT) | NowCast Conc. | AQI | AQI Category | Raw Conc. | Conc. Unit | Duration | QC Name |
|---|---|---|---|---|---|---|---|---|---|---|
| M1 | Kigali | PM2.5 - Principal | 1/1/2023 01:00 | 45.8 | 126 | Unhealthy for Sensitive Groups | 46.7 | UG/M3 | 1 Hr | Valid |
| M2 | Kigali | PM2.5 - Principal | 1/1/2023 04:00 | 35.3 | 100 | Moderate | 28.5 | UG/M3 | 1 Hr | Valid |
| M3 | Kigali | PM2.5 - Principal | 1/2/2023 01:00 | 58.7 | 153 | Unhealthy | 63.4 | UG/M3 | 1 Hr | Valid |
| M4 | Kigali | PM2.5 - Principal | 9/4/2023 01:00 | 78.2 | 163 | Unhealthy | 76.7 | UG/M3 | 1 Hr | Suspect |
| M5 | Kigali | PM2.5 - Principal | 2/27/2023 16:00 | -999 | -999 | (blank) | 23.6 | UG/M3 | 1 Hr | Valid |

## 3NF

**Dependency removed (transitive dependency):** each descriptive value is identified by its own code, not by Measurement_ID: Site_ID determines the site name, Parameter_ID the parameter name, and so on for the AQI category, QC status, concentration unit and duration. Each one moves to its own table and is stored once. The measurement table keeps only the codes.

SITE

| Site_ID | Site_Name |
|---|---|
| 1 | Kigali |

PARAMETER

| Parameter_ID | Parameter_Name |
|---|---|
| 1 | PM2.5 - Principal |

AQI_CATEGORY

| AQI_Category_ID | Category_Name |
|---|---|
| 1 | Good |
| 2 | Moderate |
| 3 | Unhealthy for Sensitive Groups |
| 4 | Unhealthy |

QC_STATUS

| QC_Status_ID | QC_Name |
|---|---|
| 1 | Valid |
| 2 | Missing |
| 3 | Suspect |
| 4 | Invalid |

CONCENTRATION_UNIT

| Unit_ID | Unit_Name |
|---|---|
| 1 | UG/M3 |

MEASUREMENT_DURATION

| Duration_ID | Duration_Name |
|---|---|
| 1 | 1 Hr |

AIR_QUALITY_MEASUREMENT

| Measurement_ID | Site_ID | Parameter_ID | AQI_Category_ID | QC_Status_ID | Unit_ID | Duration_ID | Measurement_DateTime | NowCast_Conc | AQI | Raw_Conc |
|---|---|---|---|---|---|---|---|---|---|---|
| M1 | 1 | 1 | 3 | 1 | 1 | 1 | 1/1/2023 01:00 | 45.8 | 126 | 46.7 |
| M2 | 1 | 1 | 2 | 1 | 1 | 1 | 1/1/2023 04:00 | 35.3 | 100 | 28.5 |
| M3 | 1 | 1 | 4 | 1 | 1 | 1 | 1/2/2023 01:00 | 58.7 | 153 | 63.4 |
| M4 | 1 | 1 | 4 | 3 | 1 | 1 | 9/4/2023 01:00 | 78.2 | 163 | 76.7 |
| M5 | 1 | 1 | NULL | 1 | 1 | 1 | 2/27/2023 16:00 | NULL | NULL | 23.6 |

**Design decisions**
- **AQI category:** in this file the category always matches the AQI value (0 mismatches in the 9,214 rows that have an AQI). We keep the category reported by the source and do not recalculate it. The 12 rows with no AQI keep a NULL category until Phase IV.
- **Unit and duration:** every row currently holds one value (UG/M3 and 1 Hr), but a measurement's unit and duration are not fixed by the parameter in general, so they stay attributes of the measurement and are stored in their own tables.
- **Many-to-many:** the data has no many-to-many relationship. Every lookup table has a one-to-many relationship with AIR_QUALITY_MEASUREMENT, so no junction table is needed.

## Field mapping: raw column to target

| Raw column | Target table.column | Conversion or reason |
|---|---|---|
| Site | SITE.Site_Name (linked by Site_ID) | None |
| Parameter | PARAMETER.Parameter_Name (linked by Parameter_ID) | None |
| Date (LT) | AIR_QUALITY_MEASUREMENT.Measurement_DateTime | Text "M/D/YYYY HH:MM" converted to a date and time |
| Year | Dropped | Calculated from Measurement_DateTime |
| Month | Dropped | Calculated from Measurement_DateTime |
| Day | Dropped | Calculated from Measurement_DateTime |
| Hour | Dropped | Calculated from Measurement_DateTime |
| NowCast Conc. | AIR_QUALITY_MEASUREMENT.NowCast_Conc | Number; -999 (12 cells) becomes NULL |
| AQI | AIR_QUALITY_MEASUREMENT.AQI | Number; -999 (12 cells) becomes NULL |
| AQI Category | AQI_CATEGORY.Category_Name (linked by AQI_Category_ID) | Blank (12 rows) becomes NULL |
| Raw Conc. | AIR_QUALITY_MEASUREMENT.Raw_Conc | Number; -999 (6 cells) becomes NULL; the 0.0 in 7 Missing rows is decided in Phase IV |
| Conc. Unit | CONCENTRATION_UNIT.Unit_Name (linked by Unit_ID) | None |
| Duration | MEASUREMENT_DURATION.Duration_Name (linked by Duration_ID) | None |
| QC Name | QC_STATUS.QC_Name (linked by QC_Status_ID) | None |
| (new) | AIR_QUALITY_MEASUREMENT.Measurement_ID | New key created in Phase IV |

These conversions are the starting list for the Phase IV cleaning checklist.
