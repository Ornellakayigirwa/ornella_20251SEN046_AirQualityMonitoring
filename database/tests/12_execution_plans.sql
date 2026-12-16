
-- TEST 1: Execution plan for searching by Site_ID

EXPLAIN PLAN FOR
SELECT *
FROM AIR_QUALITY_MEASUREMENT
WHERE Site_ID = 2;

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);


-- TEST 2: Execution plan for searching by Site_ID, Parameter_ID and Measurement_DateTime

EXPLAIN PLAN FOR
SELECT *
FROM AIR_QUALITY_MEASUREMENT
WHERE Site_ID = 2
AND Parameter_ID = 2
AND Measurement_DateTime =
    TO_DATE('01/10/2023 01:00', 'MM/DD/YYYY HH24:MI');

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);
