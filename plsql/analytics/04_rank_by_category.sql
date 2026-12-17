-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


SELECT
    c.category_name,
    m.measurement_id,
    m.nowcast_conc,
    DENSE_RANK() OVER (
        PARTITION BY c.category_name
        ORDER BY m.nowcast_conc DESC
    ) AS category_rank
FROM air_quality_measurement m
JOIN aqi_category c
    ON m.aqi_category_id = c.aqi_category_id
WHERE m.nowcast_conc IS NOT NULL
ORDER BY c.category_name, category_rank;
