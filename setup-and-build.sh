#!/bin/bash
# OP Assistant - Automated Setup Script for Mac/Linux
# This script installs all required Android development tools and builds the app

set -e

echo "==========================================="
echo " OP Assistant - Android Setup & Build"
echo "==========================================="
echo ""

# Check if Java is installed
echo "[1/4] Checking Java installation..."
if ! command -v java &> /dev/null; then
    echo "ERROR: Java is not installed"
    echo "Please install Java JDK from: https://www.oracle.com/java/technologies/downloads/"
    exit 1
fi
echo "OK - Java found"
echo ""

# Setup Android SDK directory
echo "[2/4] Setting up Android SDK..."
if [ -z "$ANDROID_HOME" ]; then
    ANDROID_HOME="$HOME/Android/sdk"
fi

if [ ! -d "$ANDROID_HOME" ]; then
    echo "Creating Android SDK directory at: $ANDROID_HOME"
    mkdir -p "$ANDROID_HOME"
fi

echo "Android SDK path: $ANDROID_HOME"
echo ""

# Check if Android SDK tools are installed
echo "[3/4] Checking Android SDK tools..."
if [ ! -f "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" ]; then
    echo "Please download Android SDK command-line tools from:"
    echo "https://developer.android.com/studio"
    echo "Choose 'Command line tools only'"
    echo "Extract to: $ANDROID_HOME/cmdline-tools/latest"
    echo ""
    read -p "Press Enter once you've completed the download and extraction..."
fi

if [ -f "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" ]; then
    echo "Installing Android SDK components..."
    "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" --licenses
    "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" "platforms;android-34" "build-tools;34.0.0" "platform-tools"
fi
echo ""

# Build the APK
echo "[4/4] Building OP Assistant APK..."
cd "$(dirname "$0")"
./gradlew build

if [ $? -eq 0 ]; then
    echo ""
    echo "==========================================="
    echo "SUCCESS! APK built successfully!"
    echo "==========================================="
    echo ""
    APK_PATH="$(pwd)/app/build/outputs/apk/debug/app-debug.apk"
    echo "APK location: $APK_PATH"
    echo ""
    echo "Next steps:"
    echo "1. Connect your OnePlus device via USB"
    echo "2. Enable USB Debugging on device"
    echo "3. Run: adb install -r $APK_PATH"
    echo ""
else
    echo ""
    echo "Build failed. Check errors above."
    echo ""
    exit 1
fi
