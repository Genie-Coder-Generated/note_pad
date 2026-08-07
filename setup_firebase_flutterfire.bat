@echo off
title FlutterFire Setup - Shohidul Islam

:: Set working directory to the script's location
cd /d "%~dp0"

:: Author: Shohidul Islam
:: Date: 2025-05-23
:: Description: Installs Firebase CLI, configures FlutterFire CLI, and adds firebase_core dependency.

echo.
echo 🔧 Installing Firebase CLI...
call npm install -g firebase-tools

echo.
echo ✅ Verifying Firebase CLI version...
firebase --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Firebase CLI installation failed.
    pause
    exit /b 1
)

echo.
echo 🔐 Logging into Firebase...
firebase login
if errorlevel 1 (
    echo ❌ Firebase login failed.
    pause
    exit /b 1
)

echo.
echo 📦 Activating FlutterFire CLI...
dart pub global activate flutterfire_cli
if errorlevel 1 (
    echo ❌ Failed to activate FlutterFire CLI.
    pause
    exit /b 1
)

echo.
echo ⚙️  Configuring FlutterFire project...
flutterfire configure
if errorlevel 1 (
    echo ❌ FlutterFire configuration failed.
    pause
    exit /b 1
)

echo.
echo 📂 Moving firebase_options.dart to custom directory...
move /Y lib\firebase_options.dart src\config\register\lib\config\firebase_options.dart
if errorlevel 1 (
    echo ⚠️ Could not move firebase_options.dart. Check path or generate manually.
) else (
    echo ✅ Moved successfully.
)

echo.
echo 🎉 Firebase and FlutterFire setup completed successfully!

echo.
pause
