@echo off
setlocal EnableExtensions
REM ==========================================================
REM  Tradition Maps - EXPORT database + uploaded images
REM  Creates the folder "data-export" next to this script:
REM    data-export\tradition_maps.sql   (PostgreSQL dump)
REM    data-export\uploads\             (uploaded images)
REM  Requires: Docker Desktop running, app started with
REM            "docker compose up -d"
REM ==========================================================
cd /d "%~dp0"

set "OUT=data-export"
set "DB_USER=admin"
if exist ".env" (
  for /f "usebackq eol=# tokens=1,* delims==" %%A in (".env") do (
    if /i "%%A"=="DB_USER" set "DB_USER=%%B"
  )
)

echo.
echo === Tradition Maps: export ===
echo.

docker compose exec -T postgres true >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Cannot reach the postgres container of this project.
  goto :notrunning
)
docker compose exec -T app true >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Cannot reach the app container of this project.
  goto :notrunning
)

if exist "%OUT%\" (
  choice /c YN /m "Folder %OUT% already exists. Replace it with a new export"
  if errorlevel 2 goto :cancel
  rmdir /s /q "%OUT%"
)
mkdir "%OUT%"

echo [1/2] Dumping the database...
docker compose exec -T postgres pg_dump -U "%DB_USER%" -d tradition_maps --clean --if-exists --no-owner --no-privileges -f /tmp/tradition_maps.sql
if errorlevel 1 goto :fail
docker compose cp postgres:/tmp/tradition_maps.sql "%OUT%/tradition_maps.sql"
if errorlevel 1 goto :fail
docker compose exec -T postgres rm -f /tmp/tradition_maps.sql

echo [2/2] Copying uploaded images...
docker compose cp app:/app/public/uploads "%OUT%/uploads"
if errorlevel 1 goto :fail

echo.
echo Export complete:  %CD%\%OUT%
echo Send this folder together with the project code.
goto :end

:notrunning
echo.
echo Containers of this project, as seen from this folder:
docker compose ps -a
echo.
echo If the list is empty or not "running", start the app from THIS folder with:
echo     docker compose up -d
goto :fail

:cancel
echo Cancelled. Nothing was changed.
goto :end

:fail
echo.
echo Export FAILED - see the messages above.
pause
exit /b 1

:end
echo.
pause
exit /b 0
