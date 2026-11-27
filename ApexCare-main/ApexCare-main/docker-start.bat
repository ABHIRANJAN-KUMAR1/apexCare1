@echo off
setlocal
cd /d "%~dp0"

:: Add Docker CLI to PATH
set "PATH=C:\Users\Abhiranjan\AppData\Local\Programs\DockerDesktop\resources\bin;%PATH%"

echo ========================================================
echo   ApexCare Healthcare Platform - Docker Deployment
echo ========================================================

:: 1. Check if Docker is installed and in PATH
where docker >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker is not found in your system PATH.
    echo Please make sure Docker Desktop is installed.
    echo.
    pause
    exit /b 1
)

:: 2. Check if Docker daemon is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker daemon is not running!
    echo Please start Docker Desktop from your Windows Start Menu and wait until it is running.
    echo.
    pause
    exit /b 1
)

echo [OK] Docker daemon is running!
echo.
echo [1/3] Checking pre-built JAR packages...
if not exist "backend\eureka-server\target\eureka-server-1.0.0.jar" (
    echo Compiling backend JARs with Maven...
    call mvn clean package -DskipTests
)

echo.
echo [2/3] Building and starting Docker containers (Microservices + PostgreSQL)...
docker compose up --build -d

echo.
echo [3/3] Checking container status...
docker compose ps

echo.
echo ========================================================
echo   ApexCare Microservices successfully deployed in Docker!
echo ========================================================
echo   - Eureka Dashboard: http://localhost:8761
echo   - API Gateway:      http://localhost:8085
echo   - PostgreSQL:       Port 5432 (Databases: auth_db1, patient_db1, appointment_db1, billing_db1)
echo.
echo   You can now test all endpoints in Postman using:
echo   ApexCare_Postman_Collection.json
echo ========================================================
pause
