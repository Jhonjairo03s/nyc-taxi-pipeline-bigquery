-- Transformación y Carga:

CREATE OR REPLACE TABLE
  `proyecto-sql-42.nyc_taxi_pipeline.gold_trips_optimized`
PARTITION BY
  trip_date
CLUSTER BY
  payment_method
AS SELECT
  vendor_id,
  passenger_count,
  trip_distance,
  pickup_location_id,
  dropoff_location_id,
  total_amount,
  DATE(pickup_datetime) AS trip_date,
  TIMESTAMP_DIFF(dropoff_datetime, pickup_datetime, MINUTE) AS trip_duration_min,
  CASE
    WHEN payment_type = '1' THEN 'Credit Card'
    WHEN payment_type = '2' THEN 'Cash'
    ELSE 'Other/Unknown'
  END AS payment_method
  FROM
    `proyecto-sql-42.nyc_taxi_pipeline.bronze_trips`
  WHERE
    total_amount > 0;
