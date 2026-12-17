-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

CREATE OR REPLACE PROCEDURE prc_batch_raise_alerts (
    p_alerts_created OUT NUMBER
)
IS
    CURSOR c_eligible IS
        SELECT
            m.measurement_id,
            m.aqi_category_id,
            m.aqi
        FROM air_quality_measurement m
        JOIN aqi_category c
            ON m.aqi_category_id = c.aqi_category_id
        WHERE c.category_name IN (
            'Unhealthy for Sensitive Groups',
            'Unhealthy'
        )
        AND m.aqi IS NOT NULL
        AND NOT EXISTS (
            SELECT 1
            FROM alert_log a
            WHERE a.measurement_id = m.measurement_id
        );

    TYPE t_id_list IS TABLE OF
        air_quality_measurement.measurement_id%TYPE;
    TYPE t_category_list IS TABLE OF
        air_quality_measurement.aqi_category_id%TYPE;
    TYPE t_aqi_list IS TABLE OF
        air_quality_measurement.aqi%TYPE;

    v_ids t_id_list;
    v_categories t_category_list;
    v_aqi_values t_aqi_list;

    v_batch_count NUMBER := 0;

BEGIN
    SAVEPOINT batch_alert_start;

    p_alerts_created := 0;

    OPEN c_eligible;

    LOOP
        FETCH c_eligible
        BULK COLLECT INTO
            v_ids,
            v_categories,
            v_aqi_values
        LIMIT 100;

        EXIT WHEN v_ids.COUNT = 0;

        FORALL i IN 1 .. v_ids.COUNT
            INSERT INTO alert_log (
                measurement_id,
                aqi_category_id,
                aqi_value
            )
            VALUES (
                v_ids(i),
                v_categories(i),
                v_aqi_values(i)
            );

        v_batch_count := v_batch_count + SQL%ROWCOUNT;
    END LOOP;

    CLOSE c_eligible;

    p_alerts_created := v_batch_count;

EXCEPTION
    WHEN OTHERS THEN
        IF c_eligible%ISOPEN THEN
            CLOSE c_eligible;
        END IF;

        ROLLBACK TO batch_alert_start;

        RAISE_APPLICATION_ERROR(
            -20024,
            'Batch alert processing failed: ' || SQLERRM
        );
END;
/
SHOW ERRORS PROCEDURE prc_batch_raise_alerts;
