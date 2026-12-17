-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

SET SERVEROUTPUT ON;

DECLARE
    v_result VARCHAR2(200);
    v_count NUMBER;
BEGIN
    pkg_aqm_operations.process_alert(478, v_result);
    DBMS_OUTPUT.PUT_LINE(v_result);

    pkg_aqm_operations.log_invalid_readings(v_count);
    DBMS_OUTPUT.PUT_LINE(
        'New rejection records: ' || v_count
    );
END;
/

COMMIT;