-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE PACKAGE BODY pkg_aqm_operations AS

    -- Private helper procedure
    PROCEDURE validate_measurement_id (
        p_measurement_id IN NUMBER
    )
    IS
        v_id NUMBER;
    BEGIN
        SELECT measurement_id
        INTO v_id
        FROM air_quality_measurement
        WHERE measurement_id = p_measurement_id;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20020,
                'Measurement does not exist.'
            );
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(
                    -20021,
                    'Measurement validation failed: ' || SQLERRM
                );
            END IF;
    END validate_measurement_id;


    PROCEDURE process_alert (
        p_measurement_id IN air_quality_measurement.measurement_id%TYPE,
        p_result OUT VARCHAR2
    )
    IS
    BEGIN
        validate_measurement_id(p_measurement_id);

        raise_alert(
            p_measurement_id => p_measurement_id,
            p_result => p_result
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20022,
                'Package alert processing failed: ' || SQLERRM
            );
    END process_alert;


    PROCEDURE log_invalid_readings (
        p_rows_logged OUT NUMBER
    )
    IS
    BEGIN
        log_rejections(p_rows_logged);

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20023,
                'Package rejection logging failed: ' || SQLERRM
            );
    END log_invalid_readings;

END pkg_aqm_operations;
/

SHOW ERRORS PACKAGE BODY pkg_aqm_operations;
