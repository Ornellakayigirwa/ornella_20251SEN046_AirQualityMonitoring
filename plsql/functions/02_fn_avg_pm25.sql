-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE FUNCTION fn_avg_pm25 (
    p_start_date IN DATE,
    p_end_date   IN DATE
)
RETURN NUMBER
IS
    v_average NUMBER;
    v_count   NUMBER;

    e_invalid_date_range EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_invalid_date_range, -20012);

BEGIN
    IF p_start_date IS NULL
       OR p_end_date IS NULL
       OR p_start_date > p_end_date
    THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Invalid date range. Check the start and end dates.'
        );
    END IF;

    SELECT AVG(nowcast_conc), COUNT(nowcast_conc)
    INTO v_average, v_count
    FROM air_quality_measurement
    WHERE measurement_datetime >= TRUNC(p_start_date)
      AND measurement_datetime < TRUNC(p_end_date) + 1;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'No PM2.5 measurements found for the selected date range.'
        );
    END IF;

    RETURN v_average;

EXCEPTION
    WHEN e_invalid_date_range THEN
        RAISE;
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20014,
            'Error calculating average PM2.5: ' || SQLERRM
        );
END;
/

SHOW ERRORS FUNCTION fn_avg_pm25;

