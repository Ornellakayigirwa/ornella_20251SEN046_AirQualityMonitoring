
-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

CREATE OR REPLACE FUNCTION fn_check_alert (
    p_measurement_id IN air_quality_measurement.measurement_id%TYPE
)
RETURN NUMBER
IS
    v_category_name aqi_category.category_name%TYPE;
BEGIN
    SELECT c.category_name
    INTO v_category_name
    FROM air_quality_measurement m
    JOIN aqi_category c
      ON m.aqi_category_id = c.aqi_category_id
    WHERE m.measurement_id = p_measurement_id;

    IF v_category_name IN (
        'Unhealthy for Sensitive Groups',
        'Unhealthy'
    ) THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Measurement not found or has no AQI category.'
        );
    WHEN TOO_MANY_ROWS THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Unexpected multiple measurement records found.'
        );
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Error checking alert eligibility: ' || SQLERRM
        );
END;
/

SHOW ERRORS FUNCTION fn_check_alert;
