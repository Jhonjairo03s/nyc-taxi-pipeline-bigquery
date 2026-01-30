-- infraestructura (DDL):

CREATE SCHEMA IF NOT EXISTS
  `proyecto-sql-42.nyc_taxi_pipeline`;

-- Extracción:

CREATE OR REPLACE TABLE
  `proyecto-sql-42.nyc_taxi_pipeline.bronze_trips` AS
  SELECT
    *
  FROM
    `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2018`
  WHERE
    EXTRACT(YEAR FROM pickup_datetime) = 2018 AND
    EXTRACT(MONTH FROM pickup_datetime) = 1;

