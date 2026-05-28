@echo off
title AI Assistant - Stop

echo Stopping AI Assistant...

:: Kill any java process running our JAR on port 8089
for /f "tokens=5" %%a in ('netstat -aon ^| findstr ":8089 "') do (
    set PID=%%a
)

if defined PID (
    taskkill /PID %PID% /F >nul 2>&1
    echo AI Assistant stopped successfully.
) else (
    echo AI Assistant does not appear to be running.
)

echo.
pause
