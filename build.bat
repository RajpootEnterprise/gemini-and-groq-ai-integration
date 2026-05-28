@echo off
title AI Assistant - Build

echo ================================================
echo   AI Assistant - Build Script
echo ================================================
echo.

cd /d "%~dp0"

:: Check Java
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java 21 is not installed.
    echo Download from: https://adoptium.net
    pause
    exit /b 1
)

echo Building application... (this may take a minute on first run)
echo.

call mvnw.cmd clean package -DskipTests

if errorlevel 1 (
    echo.
    echo BUILD FAILED. Please check the errors above.
    pause
    exit /b 1
)

echo.
echo ================================================
echo   BUILD SUCCESSFUL!
echo   You can now run launch.bat or launch.vbs
echo ================================================
echo.
pause
