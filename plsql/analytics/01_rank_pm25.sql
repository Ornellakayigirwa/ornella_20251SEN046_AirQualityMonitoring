
-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)

SELECT
    measurement_id,
    measurement_datetime,
    nowcast_conc,
    RANK() OVER (
        ORDER BY nowcast_conc DESC
    ) AS concentration_rank
FROM air_quality_measurement
WHERE nowcast_conc IS NOT NULL
FETCH FIRST 20 ROWS ONLY;
