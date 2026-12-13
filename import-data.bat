@echo off
setlocal EnableExtensions
REM ==========================================================
REM  Tradition Maps - IMPORT database + uploaded images
REM  Restores an export made with export-data.bat into this
REM  deployment. Usage:
REM    import-data.bat                 (uses .\data-export)
REM    import-data.bat path\to\export  (uses another folder)
REM  WARNING: replaces ALL existing places, traditions and
REM           images in this deployment.
REM  Requires: Docker Desktop running.
REM ==========================================================
cd /d "%~dp0"

set "IN=data-export"
if not "%~1"=="" set "IN=%~1"

set "DB_USER=admin"
set "PORT=3000"
if exist ".env" (
  for /f "usebackq eol=# tokens=1,* delims==" %%A in (".env") do (
    if /i "%%A"=="DB_USER" set "DB_USER=%%B"
    if /i "%%A"=="PORT" set "PORT=%%B"
  )
)

echo.
echo === Tradition Maps: import ===
echo.

if not exist "%IN%\tradition_maps.sql" (
  echo [ERROR] "%IN%\tradition_maps.sql" was not found.
  echo         Put the exported "data-export" folder next to this script,
  echo         or run:  import-data.bat path\to\export-folder
  goto :fail
)

echo This will REPLACE all places, traditions and images in this
echo deployment with the contents of "%IN%".
choice /c YN /m "Continue"
if errorlevel 2 goto :cancel

echo [1/5] Starting the containers (the first run builds the image and can take a few minutes)...
docker compose up -d --build
if errorlevel 1 goto :fail

echo [2/5] Waiting for the database...
set /a TRIES=0
:waitdb
docker compose exec -T postgres psql -U "%DB_USER%" -d tradition_maps -c "select 1" >nul 2>&1
if not errorlevel 1 goto :dbready
set /a TRIES+=1
if %TRIES% geq 30 (
  echo [ERROR] The database did not become ready in time.
  goto :fail
)
timeout /t 2 /nobreak >nul
goto :waitdb
:dbready

echo [3/5] Restoring the database...
docker compose stop app >nul
docker compose cp "%IN%/tradition_maps.sql" postgres:/tmp/tradition_maps.sql
if errorlevel 1 goto :failstart
docker compose exec -T postgres psql -U "%DB_USER%" -d tradition_maps -v ON_ERROR_STOP=1 -q -f /tmp/tradition_maps.sql
if errorlevel 1 goto :failstart
docker compose exec -T postgres rm -f /tmp/tradition_maps.sql

echo [4/5] Starting the app...
docker compose start app
if errorlevel 1 goto :fail

echo [5/5] Copying uploaded images...
if exist "%IN%\uploads\" (
  docker compose cp "%IN%/uploads/." app:/app/public/uploads
  if errorlevel 1 goto :fail
) else (
  echo No "uploads" folder in the export - skipping images.
)

echo.
echo Import complete. Open http://localhost:%PORT%
goto :end

:cancel
echo Cancelled. Nothing was changed.
goto :end

:failstart
docker compose start app >nul 2>&1

:fail
echo.
echo Import FAILED - see the messages above.
pause
exit /b 1

:end
echo.
pause
exit /b 0
