@echo off
REM OP Assistant - Automated Setup Script for Windows
REM This script installs all required Android development tools and builds the app

setlocal enabledelayedexpansion

echo ============================================
echo  OP Assistant - Android Setup & Build
echo ============================================
echo.

REM Check if Java is installed
echo [1/4] Checking Java installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java JDK from: https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b 1
)
echo OK - Java found
echo.

REM Check/Create Android SDK directory
echo [2/4] Setting up Android SDK...
if not defined ANDROID_HOME (
    set ANDROID_HOME=%USERPROFILE%\AppData\Local\Android\sdk
)

if not exist "%ANDROID_HOME%" (
    echo Creating Android SDK directory at: %ANDROID_HOME%
    mkdir "%ANDROID_HOME%"
)

setx ANDROID_HOME "%ANDROID_HOME%"
echo Android SDK path: %ANDROID_HOME%
echo.

REM Check if we need to download command-line tools
echo [3/4] Checking Android SDK tools...
if not exist "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" (
    echo Downloading Android SDK tools...
    echo NOTE: You may need to download manually if this fails
    echo Download from: https://developer.android.com/studio
    echo Choose "Command line tools only"
    echo.
    echo Once downloaded, extract to: %ANDROID_HOME%\cmdline-tools\latest
    pause
)

if exist "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" (
    echo Installing Android SDK components...
    call "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --licenses
    call "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" "platforms;android-34" "build-tools;34.0.0" "platform-tools"
)
echo.

REM Build the APK
echo [4/4] Building OP Assistant APK...
cd /d "%~dp0"
call gradlew.bat build

if %errorlevel% equ 0 (
    echo.
    echo ============================================
    echo SUCCESS! APK built successfully!
    echo ============================================
    echo.
    echo APK location: %CD%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo Next steps:
    echo 1. Connect your OnePlus device via USB
    echo 2. Enable USB Debugging on device
    echo 3. Run: adb install -r app/build/outputs/apk/debug/app-debug.apk
    echo.
) else (
    echo.
    echo Build failed. Check errors above.
    echo.
)

pause
