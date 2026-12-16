INSERT INTO AIR_QUALITY_MEASUREMENT (
    Site_ID,
    Parameter_ID,
    AQI_Category_ID,
    QC_Status_ID,
    Unit_ID,
    Duration_ID,
    Measurement_DateTime,
    NowCast_Conc,
    AQI,
    Raw_Conc
)
SELECT
    si.Site_ID,
    p.Parameter_ID,
    c.AQI_Category_ID,
    q.QC_Status_ID,
    u.Unit_ID,
    d.Duration_ID,

    TO_DATE(
        TRIM(s.Date_LT),
        'MM/DD/YYYY HH24:MI'
    ),

    TO_NUMBER(NULLIF(TRIM(s.NowCast_Conc_Text), '-999')),
    TO_NUMBER(NULLIF(TRIM(s.AQI_Text), '-999')),
    TO_NUMBER(NULLIF(TRIM(s.Raw_Conc_Text), '-999'))

FROM STG_AIR_QUALITY_RAW s

JOIN SITE si
    ON TRIM(s.Site) = si.Site_Name

JOIN PARAMETER p
    ON TRIM(s.Parameter) = p.Parameter_Name

LEFT JOIN AQI_CATEGORY c
    ON TRIM(s.AQI_Category) = c.Category_Name
    AND UPPER(TRIM(s.AQI_Category)) <> 'N/A'

JOIN QC_STATUS q
    ON TRIM(s.QC_Name) = q.QC_Name

JOIN CONCENTRATION_UNIT u
    ON TRIM(s.Conc_Unit) = u.Unit_Name

JOIN MEASUREMENT_DURATION d
    ON TRIM(s.Duration) = d.Duration_Name;

COMMIT;


