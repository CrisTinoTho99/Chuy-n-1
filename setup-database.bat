@echo off
echo Starting MySQL and Creating Database...
echo.

REM Navigate to XAMPP MySQL directory
cd C:\xampp\mysql\bin

REM Run the SQL script
mysql -u root < "e:\BTCD1\setup-database.sql"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✓ Database created successfully!
    echo ✓ You can now run the Spring Boot application
    echo.
    pause
) else (
    echo.
    echo ✗ Error creating database
    echo Please make sure:
    echo 1. XAMPP MySQL is running
    echo 2. MySQL is in C:\xampp\mysql\bin\
    echo.
    pause
)
