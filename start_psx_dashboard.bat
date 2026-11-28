@echo off
setlocal

title PSX Financial Dashboard

set "PROJECT_DIR=%~dp0"
set "BACKEND_DIR=%PROJECT_DIR%"
set "FRONTEND_DIR=%PROJECT_DIR%frontend"
set "PYTHON_EXE=%PROJECT_DIR%.venv\Scripts\python.exe"
set "XAMPP_DIR=%XAMPP_DIR%"

if not defined XAMPP_DIR set "XAMPP_DIR=C:\xampp"

if not exist "%PYTHON_EXE%" (
    echo ERROR: Python virtual environment was not found:
    echo        "%PYTHON_EXE%"
    pause
    exit /b 1
)

if not exist "%FRONTEND_DIR%\package.json" (
    echo ERROR: Frontend project was not found:
    echo        "%FRONTEND_DIR%"
    pause
    exit /b 1
)

if not exist "%XAMPP_DIR%\xampp_start.exe" (
    echo ERROR: XAMPP was not found:
    echo        "%XAMPP_DIR%"
    echo.
    echo Edit this file and set XAMPP_DIR to your XAMPP installation folder.
    pause
    exit /b 1
)

echo Starting XAMPP...
start "" "%XAMPP_DIR%\xampp_start.exe"

echo Waiting for MySQL...
timeout /t 8 /nobreak >nul

echo Starting PSX backend...
start "PSX Backend" /D "%BACKEND_DIR%" "%ComSpec%" /k ""%PYTHON_EXE%" -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"

echo Waiting for backend...
timeout /t 5 /nobreak >nul

echo Starting PSX frontend...
start "PSX Frontend" /D "%FRONTEND_DIR%" "%ComSpec%" /k "npm run dev"

echo Waiting for frontend...
timeout /t 5 /nobreak >nul

echo Opening PSX Dashboard...
start "" "http://127.0.0.1:5173"

exit /b 0
