-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)
SELECT
    measurement_datetime,
    nowcast_conc,
    LAG(nowcast_conc) OVER (
        ORDER BY measurement_datetime
    ) AS previous_concentration,
    nowcast_conc - LAG(nowcast_conc) OVER (
        ORDER BY measurement_datetime
    ) AS concentration_change
FROM air_quality_measurement
WHERE nowcast_conc IS NOT NULL
ORDER BY measurement_datetime;
