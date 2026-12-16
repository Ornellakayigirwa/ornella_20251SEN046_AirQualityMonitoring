

CREATE TABLE STG_AIR_QUALITY_RAW (
    Site VARCHAR2(100),
    Parameter VARCHAR2(100),
    Date_LT VARCHAR2(50),
    Year_Text VARCHAR2(10),
    Month_Text VARCHAR2(10),
    Day_Text VARCHAR2(10),
    Hour_Text VARCHAR2(10),
    NowCast_Conc_Text VARCHAR2(30),
    AQI_Text VARCHAR2(30),
    AQI_Category VARCHAR2(100),
    Raw_Conc_Text VARCHAR2(30),
    Conc_Unit VARCHAR2(30),
    Duration VARCHAR2(30),
    QC_Name VARCHAR2(30)
)
TABLESPACE AQM_DATA;

SELECT COUNT(*) AS total_records
FROM STG_AIR_QUALITY_RAW;


