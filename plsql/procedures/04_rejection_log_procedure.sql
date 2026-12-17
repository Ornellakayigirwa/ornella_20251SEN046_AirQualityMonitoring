

-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

CREATE OR REPLACE PROCEDURE log_rejections (
    p_rows_logged OUT NUMBER
)
IS
BEGIN
    INSERT INTO rejection_log (
        measurement_id,
        qc_status_id,
        rejection_reason
    )
    SELECT
        m.measurement_id,
        m.qc_status_id,
        q.qc_name
    FROM air_quality_measurement m
    JOIN qc_status q
        ON m.qc_status_id = q.qc_status_id
    WHERE q.qc_name IN ('Missing', 'Invalid')
      AND NOT EXISTS (
          SELECT 1
          FROM rejection_log r
          WHERE r.measurement_id = m.measurement_id
      );

    p_rows_logged := SQL%ROWCOUNT;

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'A rejection record already exists for this measurement.'
        );
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Error logging rejected readings: ' || SQLERRM
        );
END;
/

SHOW ERRORS PROCEDURE log_rejections;
