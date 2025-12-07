@echo off
REM Run this script in Command Prompt: setup_database_windows.bat

echo Creating database and importing CSV...
sqlite3 sales.db".import --csv car_sales_data.csv temp"

echo Running SQL setup queries...
sqlite3 sales.db < schema.sql
sqlite3 sales.db < queries.sql

echo Database setup complete.
pause
