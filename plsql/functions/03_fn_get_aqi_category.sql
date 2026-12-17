-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE FUNCTION fn_get_aqi_category (
    p_aqi IN air_quality_measurement.aqi%TYPE
)
RETURN VARCHAR2
IS
    v_category_name aqi_category.category_name%TYPE;
BEGIN
    IF p_aqi IS NULL OR p_aqi < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20015,
            'AQI must be a non-negative value.'
        );
    END IF;

    SELECT category_name
    INTO v_category_name
    FROM aqi_category
    WHERE p_aqi BETWEEN
        CASE category_name
            WHEN 'Good' THEN 0
            WHEN 'Moderate' THEN 51
            WHEN 'Unhealthy for Sensitive Groups' THEN 101
            WHEN 'Unhealthy' THEN 151
        END
        AND
        CASE category_name
            WHEN 'Good' THEN 50
            WHEN 'Moderate' THEN 100
            WHEN 'Unhealthy for Sensitive Groups' THEN 150
            WHEN 'Unhealthy' THEN 500
        END;

    RETURN v_category_name;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20016,
            'No AQI category found for this value.'
        );

    WHEN TOO_MANY_ROWS THEN
        RAISE_APPLICATION_ERROR(
            -20017,
            'Multiple AQI categories matched this value.'
        );

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20018,
                'Error retrieving AQI category: ' || SQLERRM
            );
        END IF;
END;
/
SHOW ERRORS FUNCTION fn_get_aqi_category;
