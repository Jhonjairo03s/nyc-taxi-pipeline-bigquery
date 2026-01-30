-- Validación:

-- Query sobre viajes Bronze (91.91 MB procesados)
SELECT
  COUNT(*)
FROM
  `proyecto-sql-42.nyc_taxi_pipeline.bronze_trips`
WHERE
  DATE(pickup_datetime) = '2018-01-15'
  AND
  payment_type = '1';

-- Query sobre viajes Gold (4.46 MB procesados)
SELECT
  COUNT(*)
FROM
  `proyecto-sql-42.nyc_taxi_pipeline.gold_trips_optimized`
WHERE
  trip_date = '2018-01-15'
  AND
  payment_method = 'Credit Card'
