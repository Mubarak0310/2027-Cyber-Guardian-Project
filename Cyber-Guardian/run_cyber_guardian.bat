@echo off
SETLOCAL EnableDelayedExpansion

:: --- CONFIGURATION ---
SET "ROOT_DIR=%~dp0Cyber-Guardian"
SET "API_DIR=%ROOT_DIR%\artifacts\api-server"
SET "UI_DIR=%ROOT_DIR%\artifacts\cyber-guardian"
SET "PORT_API=5000"
SET "PORT_UI=3000"
SET "DATABASE_URL=postgres://localhost/dummy"
SET "BASE_PATH=/"

echo ===================================================
echo   CYBER-GUARDIAN LAUNCHER
echo ===================================================

:: Check if the directory exists
IF NOT EXIST "%ROOT_DIR%" (
    echo [ERROR] Could not find Cyber-Guardian folder.
    echo Please ensure this .bat file is placed in "h:\delivery\Cyber-Guardian"
    pause
    exit /b
)

cd /d "%ROOT_DIR%"

echo [1/3] Installing/Verifying Dependencies...
call pnpm install --ignore-scripts
IF %ERRORLEVEL% NEQ 0 (
    echo [ERROR] pnpm install failed.
    pause
    exit /b
)

echo [2/3] Launching API Server on Port %PORT_API%...
start "Cyber-Guardian API" cmd /k "cd /d "%API_DIR%" && set PORT=%PORT_API% && set DATABASE_URL=%DATABASE_URL% && pnpm dev"

timeout /t 3 /nobreak > nul

echo [3/3] Launching Frontend UI on Port %PORT_UI%...
start "Cyber-Guardian UI" cmd /k "cd /d "%UI_DIR%" && set PORT=%PORT_UI% && set BASE_PATH=%BASE_PATH% && pnpm dev"

echo ===================================================
echo   SYSTEMS ONLINE
echo   API: http://localhost:%PORT_API%
echo   UI:  http://localhost:%PORT_UI%
echo ===================================================
echo Keep the other two windows open to maintain the connection.
pause
