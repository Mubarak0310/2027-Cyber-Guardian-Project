@echo off
SETLOCAL EnableDelayedExpansion

SET "ROOT_DIR=%~dp0Cyber-Guardian"
SET "API_DIR=%ROOT_DIR%\artifacts\api-server"
SET "UI_DIR=%ROOT_DIR%\artifacts\cyber-guardian"
SET "PORT_API=5000"
SET "PORT_UI=3000"
SET "DATABASE_URL=postgres://localhost/dummy"
SET "BASE_PATH=/"

echo ===================================================
echo   CYBER-GUARDIAN LAUNCHER (2027 WORKSPACE)
echo ===================================================

cd /d "%ROOT_DIR%"

where pnpm >nul 2>&1
IF %ERRORLEVEL% EQU 0 (
    SET "PNPM_CMD=pnpm"
) ELSE (
    SET "PNPM_CMD=npx pnpm"
)

echo [1/3] Checking dependencies using %PNPM_CMD%...
call %PNPM_CMD% install --ignore-scripts

echo [2/3] Launching API Server on Port %PORT_API%...
start "Cyber-Guardian API" cmd /k "cd /d "%API_DIR%" && set PORT=%PORT_API% && set DATABASE_URL=%DATABASE_URL% && %PNPM_CMD% dev"

timeout /t 3 /nobreak > nul

echo [3/3] Launching Frontend UI on Port %PORT_UI%...
start "Cyber-Guardian UI" cmd /k "cd /d "%UI_DIR%" && set PORT=%PORT_UI% && set BASE_PATH=%BASE_PATH% && %PNPM_CMD% dev"

echo ===================================================
echo   SYSTEMS ONLINE
echo   API: http://localhost:%PORT_API%
echo   UI:  http://localhost:%PORT_UI%
echo ===================================================
pause
