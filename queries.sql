-- ============================================
-- DATA POPULATION QUERIES
-- (Run after importing CSV into 'temp' table)
-- ============================================

-- Filling manufacturers Table
INSERT INTO manufacturers (name)
SELECT Manufacturer FROM temp
GROUP BY temp.Manufacturer;

-- Filling fuel_types Table (Note: corrected table name)
INSERT INTO fuel_types(name)
SELECT "Fuel type" FROM temp
GROUP BY temp."Fuel type";

-- Filling models Table
INSERT INTO models(name,manufacturer_id)
SELECT Model, manufacturers.id FROM temp
JOIN manufacturers ON manufacturers.name = temp.Manufacturer
GROUP BY temp.Model;

-- Filling cars Table
INSERT INTO cars(model_id,engine_size,fuel_type_id,year_manufactured,mileage,price)
SELECT models.id, temp."Engine size", fuel_types.id, temp."Year of manufacture", temp.Mileage, temp.price
FROM temp
JOIN models ON models.name = temp.Model
JOIN fuel_types ON fuel_types.name = temp."Fuel type";


-- ============================================
-- ANALYTICAL / BUSINESS INTELLIGENCE QUERIES
-- ============================================

-- 1. Price Analysis by Manufacturer
SELECT 
    m.name AS manufacturer,
    COUNT(c.id) AS number_of_cars,
    AVG(c.price) AS avg_price,
    MIN(c.price) AS min_price,
    MAX(c.price) AS max_price
FROM cars c
JOIN models mo ON c.model_id = mo.id
JOIN manufacturers m ON mo.manufacturer_id = m.id
GROUP BY m.name
ORDER BY avg_price DESC;

-- 2. Price Trend by Year of Manufacture
SELECT 
    year_manufactured,
    COUNT(id) AS cars_sold,
    AVG(price) AS avg_price
FROM cars
GROUP BY year_manufactured
HAVING cars_sold >= 5
ORDER BY year_manufactured;

-- 3. Analysis by Fuel Type
SELECT 
    ft.name AS fuel_type,
    COUNT(c.id) AS number_of_cars,
    AVG(c.price) AS avg_price,
    AVG(c.mileage) AS avg_mileage
FROM cars c
JOIN fuel_types ft ON c.fuel_type_id = ft.id
GROUP BY ft.name
ORDER BY number_of_cars DESC;

-- 4. Example: Hybrid cars under 50,000 miles, sorted by price
SELECT
    models.name AS model,
    manufacturers.name AS manufacturer,
    cars.engine_size,
    cars.mileage,
    cars.price
FROM cars
JOIN models ON cars.model_id = models.id
JOIN manufacturers ON models.manufacturer_id = manufacturers.id
JOIN fuel_types ON cars.fuel_type_id = fuel_types.id
WHERE fuel_types.name = 'Hybrid' AND cars.mileage < 50000
ORDER BY cars.price ASC;

-- 5. Example: Top 10 best-value cars (low mileage per year + low price)
SELECT
    manufacturers.name AS manufacturer,
    models.name AS model,
    cars.year_manufactured,
    cars.mileage,
    cars.price,
    (cars.mileage / (2024 - cars.year_manufactured)) AS avg_miles_per_year
FROM cars
JOIN models ON cars.model_id = models.id
JOIN manufacturers ON models.manufacturer_id = manufacturers.id
WHERE cars.year_manufactured > 1990
ORDER BY avg_miles_per_year ASC, cars.price ASC
LIMIT 10;