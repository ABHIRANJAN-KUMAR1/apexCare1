@echo off
setlocal
cd /d "%~dp0"

:: Add Docker CLI to PATH
set "PATH=C:\Users\Abhiranjan\AppData\Local\Programs\DockerDesktop\resources\bin;%PATH%"

echo ========================================================
echo   Stopping ApexCare Docker Containers...
echo ========================================================

docker compose down

echo.
echo All ApexCare Docker containers stopped and removed.
pause
