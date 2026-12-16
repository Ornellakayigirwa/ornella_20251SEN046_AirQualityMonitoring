-- Check measurements without a valid site
SELECT COUNT(*) AS missing_site
FROM AIR_QUALITY_MEASUREMENT m
LEFT JOIN SITE s ON m.Site_ID = s.Site_ID
WHERE s.Site_ID IS NULL;

-- Check measurements without a valid parameter
SELECT COUNT(*) AS missing_parameter
FROM AIR_QUALITY_MEASUREMENT m
LEFT JOIN PARAMETER p ON m.Parameter_ID = p.Parameter_ID
WHERE p.Parameter_ID IS NULL;

-- Check measurements without a valid QC status
SELECT COUNT(*) AS missing_qc
FROM AIR_QUALITY_MEASUREMENT m
LEFT JOIN QC_STATUS q ON m.QC_Status_ID = q.QC_Status_ID
WHERE q.QC_Status_ID IS NULL;

-- Check measurements without a valid unit
SELECT COUNT(*) AS missing_unit
FROM AIR_QUALITY_MEASUREMENT m
LEFT JOIN CONCENTRATION_UNIT u ON m.Unit_ID = u.Unit_ID
WHERE u.Unit_ID IS NULL;

-- Check measurements without a valid duration
SELECT COUNT(*) AS missing_duration
FROM AIR_QUALITY_MEASUREMENT m
LEFT JOIN MEASUREMENT_DURATION d ON m.Duration_ID = d.Duration_ID
WHERE d.Duration_ID IS NULL;