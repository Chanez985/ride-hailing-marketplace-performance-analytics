
-- ============================================================
-- Global Marketplace KPI Queries
-- ============================================================

-- 1. Global marketplace KPIs
SELECT
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount), 2) AS total_marketplace_revenue,
    ROUND(AVG(total_amount), 2) AS average_trip_value,
    ROUND(AVG(trip_distance_km), 2) AS average_distance_km,
    ROUND(AVG(trip_duration_minutes), 2) AS average_duration_min,
    ROUND(AVG(tip_rate) * 100, 2) AS average_tip_rate_percentage,
    ROUND(AVG(peak_hour_flag) * 100, 2) AS peak_hour_trip_share_percentage,
    ROUND(AVG(high_value_trip_flag) * 100, 2) AS high_value_trip_share_percentage
FROM fact_trips;

-- 2. Demand by pickup hour
SELECT
    pickup_hour,
    COUNT(*) AS trips,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_trip_value,
    ROUND(AVG(trip_duration_minutes), 2) AS average_duration_min
FROM fact_trips
GROUP BY pickup_hour
ORDER BY pickup_hour;

-- 3. Revenue by pickup period
SELECT
    pickup_period,
    COUNT(*) AS trips,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_trip_value,
    ROUND(AVG(peak_hour_flag) * 100, 2) AS peak_hour_share_percentage
FROM fact_trips
GROUP BY pickup_period
ORDER BY total_revenue DESC;
