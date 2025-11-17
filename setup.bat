@echo off
echo.
echo ====================================================
echo   Library Management System - Quick Setup (Windows)
echo ====================================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from: https://nodejs.org/
    pause
    exit /b 1
)

echo [OK] Node.js found
echo.

REM Check if PostgreSQL is installed
where psql >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: PostgreSQL is not installed!
    echo Please install PostgreSQL from: https://www.postgresql.org/download/
    pause
    exit /b 1
)

echo [OK] PostgreSQL found
echo.

REM Create database
echo Creating database...
psql -U postgres -c "CREATE DATABASE library_db;" 2>nul
echo.

REM Setup backend
echo Setting up backend...
cd backend

if not exist ".env" (
    copy .env.example .env
    echo [OK] Created .env file
) else (
    echo [OK] .env file exists
)

if not exist "node_modules" (
    echo Installing backend dependencies...
    call npm install
) else (
    echo [OK] Dependencies already installed
)

echo Running database migrations...
call npm run migration:run

echo Seeding database...
call npm run seed

echo.
echo [OK] Backend setup complete!
echo.

REM Setup frontend
echo Setting up frontend...
cd ..\frontend

if not exist "node_modules" (
    echo Installing frontend dependencies...
    call npm install
) else (
    echo [OK] Dependencies already installed
)

echo.
echo [OK] Frontend setup complete!
echo.

cd ..

echo ====================================================
echo   Setup Complete!
echo ====================================================
echo.
echo Default Admin Credentials:
echo   Email: admin@library.com
echo   Password: Admin@123
echo.
echo To start the application:
echo.
echo   Terminal 1 (Backend):
echo   cd backend
echo   npm run start:dev
echo.
echo   Terminal 2 (Frontend):
echo   cd frontend
echo   npm start
echo.
echo Then open: http://localhost:4200
echo.
echo ====================================================
echo.
pause
