CREATE DATABASE car_sales_analysis;

-- 2. Select database
USE car_sales_analysis;

-- 3. Create table
CREATE TABLE IF NOT EXISTS car_sales (
    manufacturer VARCHAR(100),
    model VARCHAR(100),
    engine_size DECIMAL(5,2),
    fuel_type VARCHAR(50),
    year_of_manufacture INT,
    mileage INT,
    price DECIMAL(12,2)
);

-- 4. Check existing records
SELECT COUNT(*) AS records_before_import
FROM car_sales;

-- 5. Clear incorrectly imported records
TRUNCATE TABLE car_sales;

-- 6. Import corrected CSV
LOAD DATA LOCAL INFILE
'C:/Users/Asus/Downloads/corrected_car_sales_data.csv'
INTO TABLE car_sales
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    manufacturer,
    model,
    engine_size,
    fuel_type,
    year_of_manufacture,
    mileage,
    price
);

-- 7. Verify total records
SELECT COUNT(*) AS total_records
FROM car_sales;

-- 8. Preview imported data
SELECT *
FROM car_sales
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM car_sales;

SELECT
    COUNT(*) AS total_cars,
    ROUND(AVG(price), 2) AS average_selling_price,
    ROUND(SUM(price), 2) AS total_revenue
FROM car_sales;


SELECT
    manufacturer,
    COUNT(*) AS total_cars,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(SUM(price), 2) AS total_revenue
FROM car_sales
GROUP BY manufacturer
ORDER BY total_cars DESC;

SELECT
    fuel_type,
    COUNT(*) AS total_cars,
    ROUND(AVG(price), 2) AS average_selling_price,
    ROUND(SUM(price), 2) AS total_revenue
FROM car_sales
GROUP BY fuel_type
ORDER BY average_selling_price DESC;

SELECT
    manufacturer,
    model,
    COUNT(*) AS total_cars,
    ROUND(AVG(price), 2) AS average_price
FROM car_sales
GROUP BY manufacturer, model
ORDER BY total_cars DESC
LIMIT 10;

SELECT
    manufacturer,
    SUM(price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(price) DESC
    ) AS revenue_rank
FROM car_sales
GROUP BY manufacturer;

SELECT
    manufacturer,
    COUNT(*) AS total_cars,
    ROUND(AVG(mileage), 2) AS average_mileage,
    MIN(mileage) AS minimum_mileage,
    MAX(mileage) AS maximum_mileage
FROM car_sales
GROUP BY manufacturer
ORDER BY average_mileage ASC;


SELECT
    manufacturer,
    model,
    year_of_manufacture,
    mileage,
    price
FROM car_sales
WHERE price > 30000
ORDER BY price DESC;


SELECT
    manufacturer,
    COUNT(*) AS premium_cars
FROM car_sales
WHERE price > 30000
GROUP BY manufacturer
ORDER BY premium_cars DESC;


SELECT
    year_of_manufacture,
    COUNT(*) AS total_cars,
    ROUND(AVG(price), 2) AS average_price
FROM car_sales
GROUP BY year_of_manufacture
ORDER BY year_of_manufacture DESC;


SELECT
    manufacturer,
    model,
    year_of_manufacture,
    mileage,
    fuel_type,
    price
FROM car_sales
ORDER BY price DESC
LIMIT 10;



SELECT
    manufacturer,
    COUNT(*) AS total_cars,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(STDDEV(price), 2) AS price_std_deviation
FROM car_sales
GROUP BY manufacturer
ORDER BY average_price DESC;



SELECT
    COUNT(*) AS total_cars,
    ROUND(SUM(price), 2) AS total_listed_value,
    ROUND(AVG(price), 2) AS average_listed_price,
    ROUND(AVG(mileage), 2) AS average_mileage,
    ROUND(AVG(engine_size), 2) AS average_engine_size
FROM car_sales;


SELECT COUNT(*) AS total_records
FROM car_sales;

SELECT
    manufacturer,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(SUM(price), 2) AS total_revenue
FROM car_sales
GROUP BY manufacturer
ORDER BY  total_listings DESC;


SELECT
    fuel_type,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_listed_price,
    ROUND(SUM(price), 2) AS aggregate_listed_value
FROM car_sales
GROUP BY fuel_type
ORDER BY average_listed_price DESC;


SELECT
    manufacturer,
    model,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_listed_price
FROM car_sales
GROUP BY manufacturer, model
ORDER BY total_listings DESC
LIMIT 10;


SELECT
    manufacturer,
    SUM(price) AS total_listed_value,
    RANK() OVER (
        ORDER BY SUM(price) DESC
    ) AS revenue_rank
FROM car_sales
GROUP BY manufacturer;


SELECT
    manufacturer,
    COUNT(*) AS total_cars,
    ROUND(AVG(mileage), 2) AS average_mileage,
    MIN(mileage) AS minimum_mileage,
    MAX(mileage) AS maximum_mileage
FROM car_sales
GROUP BY manufacturer
ORDER BY average_mileage ASC;




SELECT
    manufacturer,
    model,
    year_of_manufacture,
    mileage,
    price
FROM car_sales
WHERE price > 30000
ORDER BY price DESC;


SELECT
    COUNT(*) AS total_premium_listings
FROM car_sales
WHERE price > 30000;


SELECT
    year_of_manufacture,
    COUNT(*) AS total_cars,
    ROUND(AVG(price), 2) AS average_price
FROM car_sales
GROUP BY year_of_manufacture
ORDER BY year_of_manufacture DESC;


SELECT
    year_of_manufacture,
    COUNT(*) AS total_cars
FROM car_sales
GROUP BY year_of_manufacture
ORDER BY total_cars DESC
LIMIT 1;


SELECT
    year_of_manufacture,
    ROUND(AVG(price), 2) AS average_price
FROM car_sales
GROUP BY year_of_manufacture
ORDER BY average_price DESC
LIMIT 1;


SELECT
    manufacturer,
    model,
    year_of_manufacture,
    mileage,
    fuel_type,
    price
FROM car_sales
ORDER BY price DESC
LIMIT 10;



SELECT
    manufacturer,
    COUNT(*) AS total_cars,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(STDDEV(price), 2) AS price_std_deviation
FROM car_sales
GROUP BY manufacturer
ORDER BY average_price DESC;