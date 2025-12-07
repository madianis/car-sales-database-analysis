CREATE TABLE "manufacturers"(
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL
);

CREATE TABLE "models"(
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL,
    "manufacturer_id" INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY("manufacturer_id") REFERENCES "manufacturers"("id")

);


CREATE TABLE "fuel_types"(
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL
);

CREATE TABLE "cars"(
    "id" INTEGER PRIMARY KEY,
    "model_id" INTEGER NOT NULL,
    "engine_size" REAL NOT NULL,
    "fuel_type_id" INTEGER NOT NULL,
    "year_manufactured" INTEGER NOT NULL CHECK("year_manufactured" BETWEEN 1900 AND 2025),
    "mileage" INTEGER NOT NULL CHECK("mileage" >= 0),
    "price" INTEGER NOT NULL CHECK("price" >= 0),
    FOREIGN KEY("model_id") REFERENCES "models"("id"),
    FOREIGN KEY("fuel_type_id") REFERENCES "fuel_types"("id")

);


-- Create indexes to speed common searches

-- Speed up searches by manufacturer (for exemple: "Show all BMW's")
CREATE INDEX "idx_models_manufacturer_id" ON "models"("manufacturer_id");

-- Speed up searches by fuel type (for exemple: "Show all hybrids")
CREATE INDEX "idx_cars_fuel_type_id" ON "cars"("fuel_type_id");

-- Speed up year-based queries (for exemple: "Cars from 2015–2020")
CREATE INDEX "idx_cars_year_manufactured" ON "cars"("year_manufactured");

-- Speed up price-based searches (for exemple: "Cars under $20k")
CREATE INDEX "idx_cars_price" ON "cars"("price");

-- composite index for common combo (year and price)
CREATE INDEX "idx_cars_year_price" ON "cars"("year_manufactured", "price");
