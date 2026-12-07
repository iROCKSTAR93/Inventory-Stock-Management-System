
@echo off
title Inventory Management - Database Setup

echo ==========================================
echo   Inventory Management System
echo   Database Setup
echo ==========================================
echo.

REM MySQL database configuration
set "DB_NAME=inventory_management_test"
set "DB_DIR=%~dp0"

REM Temporary SQL file
set "TEMP_SQL=%TEMP%\inventory_setup.sql"

REM Check database folder
if not exist "%DB_DIR%" (
    echo ERROR: Database folder not found!
    pause
    exit /b 1
)

REM Check MySQL installation
where mysql >nul 2>&1
if errorlevel 1 (
    echo ERROR: MySQL is not added to PATH.
    echo Please configure the MySQL executable path.
    pause
    exit /b 1
)

echo Preparing SQL scripts...

(
    echo CREATE DATABASE IF NOT EXISTS %DB_NAME%;
    echo USE %DB_NAME%;

    for %%F in ("%DB_DIR%\*.sql") do (
        echo.
        echo -- Executing %%~nxF
        type "%%~fF"
    )
) > "%TEMP_SQL%"

echo.
echo Executing all SQL files...
echo You will be asked for your MySQL password.
echo.

mysql -h localhost -P 3306 -u root -p < "%TEMP_SQL%"

set "RESULT=%ERRORLEVEL%"

del "%TEMP_SQL%" >nul 2>&1

echo.
if "%RESULT%"=="0" (
    echo ==========================================
    echo SUCCESS: Database setup completed!
    echo ==========================================
) else (
    echo ==========================================
    echo ERROR: Database setup failed!
    echo Check the MySQL error messages above.
    echo ==========================================
)

echo.
pause
