-- Схемы
CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

-- Сырой слой (Bronze) — один в один с исходными данными
CREATE TABLE IF NOT EXISTS raw.taxi_trips (
    VendorID INTEGER,
    tpep_pickup_datetime TIMESTAMP,
    tpep_dropoff_datetime TIMESTAMP,
    passenger_count INTEGER,
    trip_distance NUMERIC(10,2),
    RatecodeID INTEGER,
    store_and_fwd_flag VARCHAR(1),
    PULocationID INTEGER,
    DOLocationID INTEGER,
    payment_type INTEGER,
    fare_amount NUMERIC(10,2),
    extra NUMERIC(10,2),
    mta_tax NUMERIC(10,2),
    tip_amount NUMERIC(10,2),
    tolls_amount NUMERIC(10,2),
    improvement_surcharge NUMERIC(10,2),
    total_amount NUMERIC(10,2),
    congestion_surcharge NUMERIC(10,2),
    airport_fee NUMERIC(10,2)
);

-- Очищенный слой (Silver) — добавим позже вычисляемые поля
CREATE TABLE IF NOT EXISTS silver.cleaned_trips (
    trip_id SERIAL PRIMARY KEY,
    vendor_id INTEGER,
    pickup_datetime TIMESTAMP,
    dropoff_datetime TIMESTAMP,
    passenger_count INTEGER,
    trip_distance NUMERIC(10,2),
    rate_code_id INTEGER,
    store_and_fwd_flag VARCHAR(1),
    pu_location_id INTEGER,
    do_location_id INTEGER,
    payment_type INTEGER,
    fare_amount NUMERIC(10,2),
    extra NUMERIC(10,2),
    mta_tax NUMERIC(10,2),
    tip_amount NUMERIC(10,2),
    tolls_amount NUMERIC(10,2),
    improvement_surcharge NUMERIC(10,2),
    total_amount NUMERIC(10,2),
    congestion_surcharge NUMERIC(10,2),
    airport_fee NUMERIC(10,2),
    -- Вычисляемые поля
    trip_duration_minutes NUMERIC(10,2),
    avg_speed_mph NUMERIC(10,2)
);

-- Золотой слой (Gold) — витрины
CREATE TABLE IF NOT EXISTS gold.hourly_stats (
    pickup_hour TIMESTAMP,
    trip_count INTEGER,
    avg_fare_amount NUMERIC(10,2),
    avg_trip_distance NUMERIC(10,2),
    total_revenue NUMERIC(12,2)
);

CREATE TABLE IF NOT EXISTS gold.popular_routes (
    pu_location_id INTEGER,
    do_location_id INTEGER,
    trip_count INTEGER,
    avg_fare NUMERIC(10,2),
    avg_distance NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS gold.daily_summary (
    pickup_date DATE,
    trip_count INTEGER,
    avg_fare_amount NUMERIC(10,2),
    total_revenue NUMERIC(14,2),
    avg_trip_duration_minutes NUMERIC(10,2)
);