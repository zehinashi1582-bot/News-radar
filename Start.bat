@echo off
setlocal
set "SERVER_ONLY=%~1"

echo Starting Information 2026 site...
echo.
echo Browser will open automatically.
echo To exit, close this window.
echo.

pushd "%~dp0"
cd /d "%~dp0"

echo Activating virtual environment...
call c:\python_venv\.venv_3116\Scripts\activate.bat

echo Clearing any existing server on port 8084...
for /f "tokens=5" %%P in ('netstat -ano ^| findstr ":8084 "') do taskkill /PID %%P /F >nul 2>&1

echo Starting server...
start "The info. server" cmd /k python -m http.server 8084 --bind 127.0.0.1

if /i "%SERVER_ONLY%"=="server-only" goto end

echo Waiting for server to start...
timeout /t 3 /nobreak >nul

echo Opening browser...
start "" "http://127.0.0.1:8084/"

pause >nul

:end
popd
endlocal
