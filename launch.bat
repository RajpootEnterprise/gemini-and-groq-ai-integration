@echo off
title AI Assistant - Groq & Gemini

echo ================================================
echo   AI Assistant - Rajpoot Enterprise
echo   Powered by Groq (LLaMA) and Google Gemini
echo ================================================
echo.

:: Move to the folder where this script lives
cd /d "%~dp0"

:: Check Java is installed
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH.
    echo.
    echo Please install Java 21 from: https://adoptium.net
    echo Then restart this script.
    echo.
    pause
    exit /b 1
)

:: Check the JAR exists
if not exist "target\ai-assistant.jar" (
    echo ERROR: Application has not been built yet.
    echo.
    echo Please run  build.bat  first.
    echo.
    pause
    exit /b 1
)

echo Starting AI Assistant on http://localhost:8089 ...
echo.
echo Press Ctrl+C to stop the application.
echo.

java -jar target\ai-assistant.jar

pause
