## UNF

The original database is represented by one wide CSV file, which has 14 attributes. One row stands for one hourly observation of PM2.5. Information about site, information about pollutants, measured values, AQI category and control information is included in one row. Some descriptive values are repeated in different rows, and parts of the date are also duplicated in addition to the full timestamp.

## 1NF

The data table complies with First Normal Form since each attribute holds a single atomic value and no repeating groups have been found in the data table. The unique combination of values from Site, Parameter and Date (LT) attributes helps identify each record uniquely. No need to delete repeating groups as the CSV file had one observation per row

## 2NF

The suggested relational model design will isolate site information from parameter information from the hourly measurements. SITE and PARAMETER have been added as separate referencing entities, with AIR_QUALITY_MEASUREMENT containing the measurements in use of the foreign keys.

Moreover, the Year, Month, Day and Hour fields have been eliminated from the measurement attributes, since they can be computed from Date (LT).

It should be noted that currently there is only one unique site and one unique parameter in the database. Thus, the separation of entities suggested is more of a logical design decision rather than an indication of partial dependencies.

## 3NF

The last logical design designates a separate table for descriptive classification and reference information. AQI_CATEGORY is used to hold distinct AQI category names, QC_STATUS is used to hold quality control classification, CONCENTRATION_UNIT is used to hold concentration unit of measurements, and MEASUREMENT_DURATION is used to hold measurement duration.

AIR_QUALITY_MEASUREMENT references the above mentioned tables via foreign keys and holds real measurements values.

In this way we avoid repeating of descriptive information in measurement records. The AQI category foreign key can be NULL since 12 source records don’t have AQI category.

The proposed design consists of seven tables that are related to each other: SITE, PARAMETER, AQI_CATEGORY, QC_STATUS, CONCENTRATION_UNIT, MEASUREMENT_DURATION, AIR_QUALITY_MEASUREMENT.

The above mentioned separation is a result of logical design and shouldn't be considered as transitive dependency if the functional dependency is not proved.