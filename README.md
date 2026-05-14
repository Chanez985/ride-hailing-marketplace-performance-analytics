# Ride-Hailing Marketplace Performance Analytics

End-to-end Data Analyst project focused on ride-hailing marketplace performance, demand analysis, revenue optimization, operational monitoring, A/B-style experimentation and demand forecasting.

This project simulates a real business analytics workflow for mobility platforms such as **Yassir, Heetch and inDrive**.

---

## Live Dashboard Demo

Interactive dashboard:

[Open the dashboard](https://chanez985.github.io/ride-hailing-marketplace-performance-analytics/dashboard/)

---

## Project Objective

The objective of this project is to analyze ride-hailing trip data in order to support business and operational decision-making.

The project answers key business questions such as:

- When is marketplace demand the highest?
- Which pickup zones generate the most trips?
- Which zones generate the highest revenue?
- What is the difference between high-volume and high-value zones?
- Which zones should be monitored in priority?
- Do peak-hour trips generate different business outcomes?
- Can hourly demand be forecasted to support driver allocation?

---

## Business Context

Ride-hailing platforms need to balance demand, driver availability, pricing, revenue and operational pressure.

This project builds a complete analytical workflow to help marketplace and operations teams:

- monitor marketplace performance;
- identify demand peaks;
- detect high-value zones;
- prioritize driver allocation;
- support incentive planning;
- analyze peak-hour behavior;
- forecast future hourly demand.

---

## Dataset

The project uses New York City Yellow Taxi trip data as a proxy for ride-hailing marketplace activity.

Main data sources:

- Yellow taxi trip records;
- Taxi zone lookup table.

The analysis was performed on a sample of **300,000 trips**, cleaned and enriched into a final analytical dataset of **289,322 valid trips**.

---

## Project Workflow

The project follows a complete Data Analyst workflow:

1. Project setup and folder organization;
2. Data loading and sampling;
3. Data quality assessment;
4. Data cleaning and business validity checks;
5. Zone enrichment using pickup and dropoff locations;
6. Feature engineering;
7. Global marketplace KPI creation;
8. Demand analysis;
9. Revenue and pricing analysis;
10. Marketplace pressure and opportunity scoring;
11. SQL data mart creation;
12. A/B-style experimentation;
13. Demand forecasting;
14. Automated Excel reporting;
15. Interactive HTML dashboard.

---

## Key Features Engineered

Several business-oriented features were created:

- trip duration in minutes;
- trip distance in kilometers;
- average speed;
- fare per kilometer;
- total amount per kilometer;
- tip rate;
- pickup hour;
- pickup day;
- pickup period;
- peak-hour flag;
- distance segment;
- duration segment;
- revenue segment;
- high-value trip flag;
- operational pressure flag.

---

## Executive KPIs

| KPI | Value |
|---|---:|
| Total Trips | 289,322 |
| Total Marketplace Revenue | 7,867,884 |
| Average Trip Value | 27.19 |
| Average Distance | 5.28 km |
| Average Duration | 14.96 min |
| Average Speed | 18.51 km/h |
| Average Tip Rate | 12.10% |
| Peak-Hour Trip Share | 37.78% |
| High-Value Trip Share | 10.00% |
| Top Pickup Borough | Manhattan |
| Top Pickup Zone | Midtown Center |

---

## Main Business Insights

### 1. Demand is highly time-dependent

Marketplace demand is lowest during late-night and early-morning hours, then increases strongly from the morning.

The highest demand is observed during the late afternoon and evening peak, especially around **17h and 18h**.

This suggests that driver allocation should be reinforced during peak hours.

---

### 2. Manhattan generates the highest trip volume

The highest pickup activity is concentrated in Manhattan zones such as:

- Midtown Center;
- Upper East Side South;
- Upper East Side North;
- Midtown East;
- Penn Station / Madison Square West;
- Times Square / Theatre District.

These zones are important for operational coverage and demand monitoring.

---

### 3. Airport zones generate the highest revenue

Although Manhattan dominates trip volume, airport zones generate the highest revenue.

The most valuable zones are:

- JFK Airport;
- LaGuardia Airport.

This confirms a key marketplace insight:

> Manhattan generates volume, while airport zones generate value.

---

### 4. Premium trips are strategically important

Standard trips represent the majority of trip volume, but premium and exceptional trips contribute disproportionately to total revenue.

This means that high-value segments should be monitored carefully for pricing, driver allocation and service quality.

---

### 5. Marketplace pressure score identifies priority zones

A marketplace pressure score was created using proxy indicators such as:

- demand intensity;
- revenue intensity;
- peak-hour activity;
- average duration;
- average speed;
- high-value trip concentration.

The highest priority zone is:

| Zone | Pressure Score | Business Opportunity Score |
|---|---:|---:|
| JFK Airport | 76.96 | 92.16 |

JFK Airport is both a critical monitoring zone and a strategic revenue zone.

---

## A/B-Style Experimentation

An A/B-style observational analysis was conducted to compare:

- **Group A - Standard Hours**
- **Group B - Peak-Hour Strategy**

The objective was to evaluate whether peak-hour trips generate different business outcomes.

### Main Result

| Metric | Group A | Group B |
|---|---:|---:|
| Average Trip Value | 27.10 | 27.36 |

The difference is statistically significant at the 5% level, with a p-value of **0.0012**.

However, the business effect is moderate. Peak-hour trips show a slightly higher average trip value, but the main value of peak-hour monitoring comes from the combination of high demand, operational pressure and revenue concentration.

---

## Demand Forecasting

A simple hourly demand forecasting model was built using:

- lag features;
- rolling averages;
- hour of day;
- day of week;
- weekend flag;
- peak-hour flag.

Two models were compared:

| Model | MAE | RMSE | MAPE |
|---|---:|---:|---:|
| Baseline - Previous Day Same Hour | 85.87 | 134.37 | 58.23% |
| Random Forest Forecasting Model | 27.09 | 35.33 | 10.40% |

The Random Forest model significantly outperformed the baseline model.

The most important predictors were:

1. `trips_lag_1`;
2. `rolling_mean_3h`;
3. `hour`;
4. `trips_lag_24`.

This shows that recent demand is the strongest signal for forecasting future demand.

---

## SQL Data Mart

A SQLite data mart was created to demonstrate SQL-based analytics.

The database contains:

- `fact_trips`
- `dim_zones`
- `marketplace_pressure_zones`
- `zone_business_recommendations`

SQL query files are available in the `sql/` folder:

- `01_data_mart_schema.sql`
- `02_kpi_queries.sql`
- `03_zone_marketplace_queries.sql`

The SQL queries calculate:

- global marketplace KPIs;
- hourly demand;
- revenue by pickup period;
- top pickup zones by demand;
- top pickup zones by revenue;
- marketplace pressure ranking;
- automated zone recommendations.

---

## Automated Excel Report

An automated Excel report was generated for business stakeholders.

The report includes:

- Executive KPIs;
- Period KPIs;
- Hourly Demand;
- Daily Demand;
- Top Pickup Zones;
- Top Routes;
- Revenue by Hour;
- Revenue by Day;
- Revenue by Zone;
- Revenue Segments;
- Marketplace Pressure;
- Business Recommendations;
- A/B-style test results;
- Forecasting evaluation;
- Feature importance.

Report file:

```text
reports/ride_hailing_marketplace_kpi_report.xlsx
```

---

## Interactive Dashboard

An interactive HTML dashboard was created to present the main results.

Dashboard file:

```text
dashboard/index.html
```

The dashboard includes:

- KPI cards;
- demand analysis;
- revenue and pricing analysis;
- marketplace pressure and opportunity zones;
- A/B-style experimentation;
- demand forecasting;
- automated business recommendations.

---

## Dashboard Screenshots

### Executive KPI Overview

![Executive KPI Overview](screenshots/01_dashboard_overview.png)

### Marketplace Demand Analysis

![Marketplace Demand Analysis](screenshots/02_marketplace_demand_analysis.png)

### Revenue & Pricing Analysis

![Revenue & Pricing Analysis](screenshots/03_revenue_pricing_analysis.png)

### Marketplace Pressure & Opportunity

![Marketplace Pressure & Opportunity](screenshots/04_marketplace_pressure_opportunity.png)

### A/B-Style Experimentation

![A/B-Style Experimentation](screenshots/05_ab_style_experimentation.png)

### Demand Forecasting

![Demand Forecasting](screenshots/06_demand_forecasting.png)

### Business Recommendations

![Business Recommendations](screenshots/07_business_recommendations.png)

---

## Tools and Technologies

- Python
- Pandas
- NumPy
- Plotly
- Scikit-learn
- SQLite
- SQL
- OpenPyXL
- Excel
- HTML
- CSS
- Jupyter Notebook
- Git
- GitHub

---

## Project Structure

```text
ride-hailing-marketplace-performance-analytics/
│
├── dashboard/
│   └── index.html
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebook/
│   └── ride_hailing_marketplace_analysis.ipynb
│
├── reports/
│   ├── ride_hailing_marketplace_kpi_report.xlsx
│   ├── global_marketplace_kpis.csv
│   ├── marketplace_pressure_zones.csv
│   ├── zone_business_recommendations.csv
│   ├── forecasting_model_evaluation.csv
│   └── other analytical outputs
│
├── screenshots/
│   ├── 01_dashboard_overview.png
│   ├── 02_marketplace_demand_analysis.png
│   ├── 03_revenue_pricing_analysis.png
│   ├── 04_marketplace_pressure_opportunity.png
│   ├── 05_ab_style_experimentation.png
│   ├── 06_demand_forecasting.png
│   └── 07_business_recommendations.png
│
├── sql/
│   ├── 01_data_mart_schema.sql
│   ├── 02_kpi_queries.sql
│   └── 03_zone_marketplace_queries.sql
│
├── README.md
├── requirements.txt
└── .gitignore
```

---

## How to Run the Project

1. Clone the repository:

```bash
git clone https://github.com/Chanez985/ride-hailing-marketplace-performance-analytics.git
```

2. Install dependencies:

```bash
pip install -r requirements.txt
```

3. Open the notebook:

```text
notebook/ride_hailing_marketplace_analysis.ipynb
```

4. Run all notebook cells.

5. Open the dashboard:

```text
dashboard/index.html
```

---

## Business Recommendations

Based on the analysis, the main recommendations are:

- Reinforce driver allocation during peak hours, especially between 16h and 19h.
- Monitor Manhattan zones for demand coverage.
- Prioritize airport zones for revenue optimization.
- Protect service availability in JFK Airport and LaGuardia Airport.
- Use forecasting outputs to anticipate demand peaks.
- Design real randomized incentive experiments to validate the impact of peak-hour strategies.

---

## Portfolio Value

This project demonstrates strong Data Analyst skills in:

- business understanding;
- data cleaning;
- KPI definition;
- feature engineering;
- dashboarding;
- SQL analytics;
- automated reporting;
- A/B-style experimentation;
- demand forecasting;
- business recommendation generation.

It is designed to be relevant for roles in:

- Data Analytics;
- Business Analytics;
- Marketplace Analytics;
- Operations Analytics;
- Commercial Performance Analytics;
- Mobility and Ride-Hailing Analytics.

---

## Author

**Chinez Benidir**  
Data Science and Statistics student  
GitHub: [Chanez985](https://github.com/Chanez985)