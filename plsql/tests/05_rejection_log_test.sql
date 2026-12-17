-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

SET SERVEROUTPUT ON;

DECLARE
    v_rows_logged NUMBER;
BEGIN
    log_rejections(v_rows_logged);

    DBMS_OUTPUT.PUT_LINE(
        'Rejection records logged: ' || v_rows_logged
    );

    COMMIT;
END;
/
 --verify 
SELECT
    rejection_id,
    measurement_id,
    qc_status_id,
    rejection_reason,
    logged_at
FROM rejection_log
ORDER BY rejection_id;