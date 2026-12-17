-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

CREATE OR REPLACE PACKAGE pkg_aqm_operations AS

    PROCEDURE process_alert (
        p_measurement_id IN air_quality_measurement.measurement_id%TYPE,
        p_result OUT VARCHAR2
    );

    PROCEDURE log_invalid_readings (
        p_rows_logged OUT NUMBER
    );

END pkg_aqm_operations;
/

SHOW ERRORS PACKAGE pkg_aqm_operations;
