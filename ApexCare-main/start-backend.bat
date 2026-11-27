@echo off
setlocal

:: Set Java 17 path if not configured
if not defined JAVA_HOME (
    set "JAVA_HOME=C:\Users\Abhiranjan\Downloads\OpenJDK17U-jdk_x64_windows_hotspot_17.0.18_8\jdk-17.0.18+8"
)
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo ========================================================
echo   Starting ApexCare Backend Microservices Platform
echo ========================================================

echo [1/6] Starting Eureka Discovery Server (Port 8761)...
start "Eureka Server [8761]" cmd /k "java -Xms64m -Xmx256m -jar backend\eureka-server\target\eureka-server-1.0.0.jar"
echo Waiting 12 seconds for Eureka to initialize...
ping 127.0.0.1 -n 13 >nul

echo [2/6] Starting Auth Service (Port 8081)...
start "Auth Service [8081]" cmd /k "java -Xms64m -Xmx256m -jar backend\auth-service\target\auth-service-1.0.0.jar"

echo [3/6] Starting Patient Service (Port 8082)...
start "Patient Service [8082]" cmd /k "java -Xms64m -Xmx256m -jar backend\patient-service\target\patient-service-1.0.0.jar"

echo [4/6] Starting Appointment Service (Port 8083)...
start "Appointment Service [8083]" cmd /k "java -Xms64m -Xmx256m -jar backend\appointment-service\target\appointment-service-1.0.0.jar"

echo [5/6] Starting Billing Service (Port 8084)...
start "Billing Service [8084]" cmd /k "java -Xms64m -Xmx256m -jar backend\billing-service\target\billing-service-1.0.0.jar"
echo Waiting 10 seconds for services to register...
ping 127.0.0.1 -n 11 >nul

echo [6/6] Starting API Gateway (Port 8085)...
start "API Gateway [8085]" cmd /k "java -Xms64m -Xmx256m -jar backend\api-gateway\target\api-gateway-1.0.0.jar"

echo ========================================================
echo   All backend services launched!
echo   Eureka Server: http://localhost:8761
echo   API Gateway:   http://localhost:8085
echo ========================================================
pause

