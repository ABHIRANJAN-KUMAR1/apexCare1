@echo off
echo ========================================================
echo   Stopping ApexCare Backend Microservices
echo ========================================================

for %%P in (8761 8081 8082 8083 8084 8085) do (
    echo Stopping process on port %%P...
    for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%%P ^| findstr LISTENING') do (
        taskkill /F /PID %%a >nul 2>&1
    )
)

echo All backend services stopped.
pause

