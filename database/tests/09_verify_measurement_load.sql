-- 1. Verify total loaded measurements
SELECT COUNT(*) AS total_measurements
FROM AIR_QUALITY_MEASUREMENT;


-- 2. Verify present numeric values
SELECT
    COUNT(*) AS total_records,
    COUNT(NowCast_Conc) AS nowcast_present,
    COUNT(AQI) AS aqi_present,
    COUNT(Raw_Conc) AS raw_conc_present
FROM AIR_QUALITY_MEASUREMENT;


-- 3. Check that -999 sentinel values were converted to NULL
SELECT COUNT(*) AS invalid_sentinel_values
FROM AIR_QUALITY_MEASUREMENT
WHERE NowCast_Conc = -999
   OR AQI = -999
   OR Raw_Conc = -999;


-- 4. Verify records in the report view
SELECT *
FROM VW_AIR_QUALITY_REPORT
WHERE ROWNUM <= 5;