CREATE OR REPLACE VIEW vw_air_quality_report AS
SELECT
    m.Measurement_ID,
    s.Site_Name,
    p.Parameter_Name,
    m.Measurement_DateTime,
    m.NowCast_Conc,
    m.AQI,
    m.Raw_Conc,
    a.Category_Name AS AQI_Category,
    q.QC_Name AS QC_Status,
    u.Unit_Name,
    d.Duration_Name
FROM AIR_QUALITY_MEASUREMENT m
JOIN SITE s ON m.Site_ID = s.Site_ID
JOIN PARAMETER p ON m.Parameter_ID = p.Parameter_ID
LEFT JOIN AQI_CATEGORY a ON m.AQI_Category_ID = a.AQI_Category_ID
JOIN QC_STATUS q ON m.QC_Status_ID = q.QC_Status_ID
JOIN CONCENTRATION_UNIT u ON m.Unit_ID = u.Unit_ID
JOIN MEASUREMENT_DURATION d ON m.Duration_ID = d.Duration_ID;


CREATE OR REPLACE VIEW vw_air_quality_summary AS
SELECT
    s.Site_Name,
    p.Parameter_Name,
    COUNT(m.Measurement_ID) AS Total_Measurements,
    ROUND(AVG(m.NowCast_Conc), 2) AS Average_NowCast,
    ROUND(MAX(m.NowCast_Conc), 2) AS Maximum_NowCast,
    ROUND(MIN(m.NowCast_Conc), 2) AS Minimum_NowCast
FROM AIR_QUALITY_MEASUREMENT m
JOIN SITE s ON m.Site_ID = s.Site_ID
JOIN PARAMETER p ON m.Parameter_ID = p.Parameter_ID
GROUP BY s.Site_Name, p.Parameter_Name;



CREATE OR REPLACE VIEW vw_measurement_readonly AS
SELECT
    Measurement_ID,
    Site_ID,
    Parameter_ID,
    Measurement_DateTime,
    NowCast_Conc,
    AQI,
    Raw_Conc
FROM AIR_QUALITY_MEASUREMENT
WITH READ ONLY;






