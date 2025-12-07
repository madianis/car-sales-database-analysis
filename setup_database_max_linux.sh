#!/bin/bash
# Run this script in terminal: bash setup_database_mac_linux.sh

echo "Creating database and importing CSV..."
sqlite3 sales.db ".import --csv car_sales_data.csv temp"

echo "Running SQL setup queries..."
sqlite3 sales < schema.sql
sqlite3 sales < queries.sql

echo "Database setup complete."