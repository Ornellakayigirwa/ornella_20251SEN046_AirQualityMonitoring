-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)
SELECT
    measurement_datetime,
    nowcast_conc,
    ROUND(
        AVG(nowcast_conc) OVER (
            ORDER BY measurement_datetime
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 3
    ) AS running_average
FROM air_quality_measurement
WHERE nowcast_conc IS NOT NULL
ORDER BY measurement_datetime;
