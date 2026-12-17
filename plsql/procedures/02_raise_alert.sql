
-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

CREATE OR REPLACE PROCEDURE raise_alert (
    p_measurement_id IN air_quality_measurement.measurement_id%TYPE,
    p_result OUT VARCHAR2
)
IS
    v_alert_required NUMBER;
    v_aqi air_quality_measurement.aqi%TYPE;
    v_category_id air_quality_measurement.aqi_category_id%TYPE;
BEGIN
    v_alert_required := fn_check_alert(p_measurement_id);

    IF v_alert_required = 1 THEN

        SELECT aqi, aqi_category_id
        INTO v_aqi, v_category_id
        FROM air_quality_measurement
        WHERE measurement_id = p_measurement_id;

        INSERT INTO alert_log (
            measurement_id,
            aqi_category_id,
            aqi_value
        )
        VALUES (
            p_measurement_id,
            v_category_id,
            v_aqi
        );

        p_result := 'Alert successfully raised for measurement '
                    || p_measurement_id;

    ELSE
        p_result := 'No alert required for this measurement.';
    END IF;

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        p_result := 'An alert already exists for this measurement.';

    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Measurement details could not be retrieved.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Error raising alert: ' || SQLERRM
        );
END;
/

SHOW ERRORS PROCEDURE raise_alert;
