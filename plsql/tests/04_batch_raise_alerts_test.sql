SET SERVEROUTPUT ON;

DECLARE
    v_total NUMBER;
BEGIN
    prc_batch_raise_alerts(v_total);

    DBMS_OUTPUT.PUT_LINE(
        'Total new alerts created: ' || v_total
    );
END;
/

SELECT COUNT(*) AS total_alerts
FROM alert_log;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT measurement_id) AS unique_measurements
FROM alert_log;

SELECT
    c.category_name,
    COUNT(*) AS total_alerts
FROM alert_log a
JOIN aqi_category c
    ON a.aqi_category_id = c.aqi_category_id
GROUP BY c.category_name;

COMMIT;