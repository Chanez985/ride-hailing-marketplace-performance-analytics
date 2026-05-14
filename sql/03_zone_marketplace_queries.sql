
-- ============================================================
-- Zone Performance and Marketplace Pressure Queries
-- ============================================================

-- 1. Top pickup zones by demand
SELECT
    pickup_borough,
    pickup_zone,
    COUNT(*) AS trips,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_trip_value,
    ROUND(AVG(peak_hour_flag) * 100, 2) AS peak_hour_share_percentage
FROM fact_trips
GROUP BY pickup_borough, pickup_zone
HAVING COUNT(*) >= 300
ORDER BY trips DESC
LIMIT 15;

-- 2. Top pickup zones by revenue
SELECT
    pickup_borough,
    pickup_zone,
    COUNT(*) AS trips,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_trip_value,
    ROUND(AVG(high_value_trip_flag) * 100, 2) AS high_value_trip_share_percentage
FROM fact_trips
GROUP BY pickup_borough, pickup_zone
HAVING COUNT(*) >= 300
ORDER BY total_revenue DESC
LIMIT 15;

-- 3. Marketplace pressure ranking
SELECT
    pickup_borough,
    pickup_zone,
    Trips,
    Total_Revenue,
    marketplace_pressure_score,
    marketplace_priority,
    business_opportunity_score,
    business_opportunity_segment
FROM marketplace_pressure_zones
ORDER BY marketplace_pressure_score DESC
LIMIT 20;

-- 4. Automated recommendations
SELECT
    pickup_borough,
    pickup_zone,
    marketplace_pressure_score,
    marketplace_priority,
    business_opportunity_score,
    business_opportunity_segment,
    Business_Recommendation
FROM zone_business_recommendations
ORDER BY marketplace_pressure_score DESC
LIMIT 20;
