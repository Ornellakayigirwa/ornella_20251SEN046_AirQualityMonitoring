# Dataset Card: Kigali US Embassy PM2.5 (T640)

## 1. Source

- **Dataset:** Chemical characterization and source apportionment of fine particulate matter in Kigali, Rwanda, using aerosol mass spectrometry.
- **Authors:** Theobard Habineza, Albert Presto, Jimmy Gasore, Allen Robinson, H. Langley DeWitt and Philip L. Croteau.
- **Repository:** KiltHub, Carnegie Mellon University.
- **DOI:** https://doi.org/10.1184/R1/30442775
- **Dataset page:** https://kilthub.cmu.edu/articles/dataset/_b_Chemical_characterization_and_source_apportionment_of_fine_particulate_matter_in_Kigali_Rwanda_using_aerosol_mass_spectrometry_b_/30442775
- **File used:** `Kigali_US_Emabassy_PM2.5_T640.csv`
- **Origin of readings:** Hourly PM2.5 measurements from the Teledyne T640 monitoring instrument at the US Embassy in Kigali, Rwanda. The measurements are included as publicly available US Embassy PM2.5 data associated with the research project.
- **Downloaded by me on:** 27/11/2026.

## 2. License

- **License:** MIT License, as listed on the KiltHub dataset page (checked 14/12/2026).
- The license permits use, copying, modification and distribution, subject to its terms, including retaining the copyright and permission notice.
- The dataset is used for academic coursework, with attribution to the original authors and Carnegie Mellon University's KiltHub repository.

## 3. Dataset Information

- **File format:** CSV (Comma-Separated Values).
- **File size:** 924,623 bytes (approximately 902.95 KiB).
- **Number of records:** 9,226.
- **Number of columns:** 14.
- **Date collected:** 1 January 2023 to 18 September 2024.
- **Geographical location:** US Embassy monitoring station, Kigali, Rwanda.
- **Measurement frequency:** Hourly.
- **Pollutant monitored:** PM2.5 (fine particulate matter).
- **Monitoring instrument:** Teledyne T640 PM2.5 mass monitor.

### What one record represents

Each row represents one hourly PM2.5 monitoring record from the Kigali US Embassy monitoring station. It contains the measurement timestamp, monitoring site, pollutant parameter, raw concentration, NowCast concentration, AQI value, AQI category, measurement unit, duration and quality-control classification.

The dataset contains 14 columns:

1. Site
2. Parameter
3. Date (LT)
4. Year
5. Month
6. Day
7. Hour
8. NowCast Conc.
9. AQI
10. AQI Category
11. Raw Conc.
12. Conc. Unit
13. Duration
14. QC Name

## 4. Data Quality Report (Counted, Not Fixed)

The original CSV was inspected to identify data-quality issues. No cleaning, correction, deletion or modification was performed on the raw dataset.

### 4.1 Record counts

| Quality check | Result |
|---|---:|
| Total records | 9,226 |
| Exact duplicate rows | 0 |
| Distinct timestamps | 9,226 |
| Valid QC records | 9,201 |
| Missing QC records | 13 |
| Suspect QC records | 11 |
| Invalid QC records | 1 |

### 4.2 Missing and special values

- **Missing QC records:** 13 rows. Seven have a raw concentration of 0, while six contain -999.
- **Special missing-value code (-999):** 30 cells in total.
  - NowCast Conc.: 12 cells.
  - AQI: 12 cells.
  - Raw Conc.: 6 cells.
- **Blank AQI Category:** 12 rows. These correspond to records where AQI and NowCast concentration contain -999.
- **Negative values:** No negative ordinary concentration measurements were identified. The value -999 is used as a special missing-value code.

### 4.3 Suspect and invalid readings

- **Suspect readings:** 11 rows. Their AQI values range from 157 to 173. These readings are flagged by the original quality-control classification and have not been removed.
- **Invalid readings:** 1 row. It contains a raw concentration of 111.4 µg/m³ against a NowCast concentration of 57.7 µg/m³. The original QC classification identifies this record as Invalid.

The missing calendar days are distributed as follows:

| Month | Missing days |
|---|---:|
| February 2023 | 4 |
| March 2023 | 26 |
| April 2023 | 17 |
| May 2023 | 1 |
| July 2023 | 28 |
| August 2023 | 3 |
| September 2023 | 15 |
| October 2023 | 26 |
| May 2024 | 17 |
| June 2024 | 30 |
| July 2024 | 31 |
| August 2024 | 31 |
| **Total** | **229** |

The dataset is not continuous. It also contains missing individual hourly observations within dates that have other recorded measurements.

### 4.4 Concentration observations

- **Highest raw concentration:** 152.3 µg/m³.
- **Lowest ordinary raw concentration:** 2.7 µg/m³.
- The highest raw concentration occurs on 13 September 2024 at 03:00.

### 4.5 Date gaps and missing hourly observations

The dataset covers the period from 1 January 2023 to 18 September 2024.

The date range contains 627 calendar days, but actual readings are present on only 398 distinct calendar days. Therefore, 229 calendar days have no records in the supplied file.


The dataset is not continuous. It also contains missing individual hourly observations within dates that have other recorded measurements.

These gaps indicate periods for which no records are present in the supplied CSV. They do not, by themselves, establish the cause of the missing observations.

## 5. Limitations

- The dataset contains missing and specially coded values that require appropriate handling during the cleaning phase.
- Some readings are classified as Suspect or Invalid by the original quality-control process.
- The monitoring records are not continuous across the entire date range.
- The dataset represents measurements from one monitoring station and should not automatically be treated as representative of every location in Kigali.
- The AQI and concentration values should be interpreted according to their respective measurement and reporting definitions.

## 6. Data Handling and Preservation

The original CSV file is stored in `data/raw/` and is preserved exactly as downloaded.

No data cleaning, deletion, imputation or correction has been applied at this stage. The quality issues identified above will be addressed during Phase IV, as required by the project instructions.

The raw dataset will serve as the original source for normalization, logical database design and subsequent database implementation.

## 7. Attribution

Habineza, T., Presto, A., Gasore, J., Robinson, A., DeWitt, H. L., & Croteau, P. (2025). *Chemical characterization and source apportionment of fine particulate matter in Kigali, Rwanda, using aerosol mass spectrometry.* Carnegie Mellon University, KiltHub.

https://doi.org/10.1184/R1/30442775





