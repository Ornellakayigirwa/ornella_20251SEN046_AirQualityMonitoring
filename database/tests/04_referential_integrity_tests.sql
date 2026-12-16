
-- Create temporary test records in the existing tables

INSERT INTO SITE (Site_Name)
VALUES ('TEST_SITE');

INSERT INTO PARAMETER (Parameter_Name)
VALUES ('TEST_PARAMETER');

INSERT INTO AQI_CATEGORY (Category_Name)
VALUES ('TEST_CATEGORY');

INSERT INTO QC_STATUS (QC_Name)
VALUES ('TEST_QC');

INSERT INTO CONCENTRATION_UNIT (Unit_Name)
VALUES ('TEST_UNIT');

INSERT INTO MEASUREMENT_DURATION (Duration_Name)
VALUES ('TEST_DURATION');

COMMIT;

--test mmasurements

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
    s.Site_ID,
    p.Parameter_ID,
    a.AQI_Category_ID,
    q.QC_Status_ID,
    u.Unit_ID,
    d.Duration_ID,
    TO_DATE('2026-12-16 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    12.5,
    50,
    13.2
FROM SITE s
CROSS JOIN PARAMETER p
CROSS JOIN AQI_CATEGORY a
CROSS JOIN QC_STATUS q
CROSS JOIN CONCENTRATION_UNIT u
CROSS JOIN MEASUREMENT_DURATION d
WHERE s.Site_Name = 'TEST_SITE'
AND p.Parameter_Name = 'TEST_PARAMETER'
AND a.Category_Name = 'TEST_CATEGORY'
AND q.QC_Name = 'TEST_QC'
AND u.Unit_Name = 'TEST_UNIT'
AND d.Duration_Name = 'TEST_DURATION';

COMMIT;



-- test no actionby attempting to delete test parameter

DELETE FROM PARAMETER
WHERE Parameter_Name = 'TEST_PARAMETER';


-- test SET NULL by deleting TEST_CATEGORY the measurement's category becomes NULL.

DELETE FROM AQI_CATEGORY
WHERE Category_Name = 'TEST_CATEGORY';

COMMIT;


-- test cascade by deleting TEST_SITE and verifying its measurement is deleted.

SELECT AQI_Category_ID
FROM AIR_QUALITY_MEASUREMENT
WHERE Site_ID = (
    SELECT Site_ID FROM SITE WHERE Site_Name = 'TEST_SITE'
);

DELETE FROM SITE
WHERE Site_Name = 'TEST_SITE';

COMMIT;

SELECT COUNT(*) AS remainings
FROM AIR_QUALITY_MEASUREMENT
WHERE Site_ID = (
    SELECT Site_ID FROM SITE WHERE Site_Name = 'TEST_SITE'
);




















