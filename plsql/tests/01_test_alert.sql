
-- Test alert creation and rollback

SET SERVEROUTPUT ON;

-- Raise alert
DECLARE
    v_result VARCHAR2(200);
BEGIN
    raise_alert(
        p_measurement_id => 478,
        p_result => v_result
    );

    DBMS_OUTPUT.PUT_LINE(v_result);
END;
/

-- Verify inserted alert
SELECT *
FROM alert_log
WHERE measurement_id = 478;


-- Rollback
ROLLBACK;

-- Verify rollback
SELECT *
FROM alert_log
WHERE measurement_id = 478;














