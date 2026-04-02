# 🚀 OP Assistant - Installation Guide

## Quick Installation (Windows)

### Option 1: Automatic Setup (Easiest)
```powershell
cd "c:\Users\MOHIT BAJIYA\OneDrive\New Folder\vs.code\OP-Assistant"
.\setup-and-build.bat
```
This script will guide you through installing Android SDK and building the app.

---

## Manual Installation Steps

### Step 1: Install Java (if not already installed)

**Check if Java is installed:**
```powershell
java -version
```

**If not installed:**
- Download Java JDK 11+ from: https://www.oracle.com/java/technologies/downloads/
- Install and accept default path
- Restart PowerShell

---

### Step 2: Download & Install Android SDK

1. **Download Android SDK Command Line Tools:**
   - Go to: https://developer.android.com/studio
   - Scroll down to "Command line tools only"
   - Download for Windows (about 500 MB)

2. **Extract to Android SDK directory:**
   ```powershell
   # Create directory
   mkdir "$env:USERPROFILE\AppData\Local\Android\sdk\cmdline-tools\latest"
   
   # Extract downloaded zip to this directory
   # (Extract the contents so you have: latest/bin, latest/lib, etc.)
   ```

3. **Set ANDROID_HOME environment variable:**
   ```powershell
   $AndroidSDK = "$env:USERPROFILE\AppData\Local\Android\sdk"
   [Environment]::SetEnvironmentVariable("ANDROID_HOME", $AndroidSDK, "User")
   
   # Verify
   echo $env:ANDROID_HOME
   ```

4. **Accept Android SDK Licenses:**
   ```powershell
   $env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"
   & "$env:ANDROID_HOME\cmdline-tools\latest\bin\sdkmanager.bat" --licenses
   # Type 'y' and press Enter for all licenses
   ```

5. **Install Required SDK Components:**
   ```powershell
   $env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"
   
   & "$env:ANDROID_HOME\cmdline-tools\latest\bin\sdkmanager.bat" `
     "platforms;android-34" `
     "build-tools;34.0.0" `
     "platform-tools"
   ```

---

### Step 3: Build the Android App

```powershell
cd "c:\Users\MOHIT BAJIYA\OneDrive\New Folder\vs.code\OP-Assistant"

# Build the APK
.\gradlew.bat build

# Or build directly without installing ADB dependencies
.\gradlew.bat assembleDebug
```

**Output:** `app\build\outputs\apk\debug\app-debug.apk`

---

### Step 4: Install on Your OnePlus Device

#### Prepare Your Device:

1. **Enable Developer Options:**
   - Go to: Settings → About phone
   - Tap "Build Number" 7 times
   - Go back, now "Developer Options" appears

2. **Enable USB Debugging:**
   - Settings → Developer Options
   - Toggle "USB Debugging" ON
   - Allow USB debugging access when prompted

3. **Connect to Computer via USB:**
   - Use a USB-C cable
   - Select "File Transfer" mode on phone (if prompted)

#### Install APK:

**Method A: Using gradlew (Automatic)**
```powershell
cd "c:\Users\MOHIT BAJIYA\OneDrive\New Folder\vs.code\OP-Assistant"
.\gradlew.bat installDebug
```

**Method B: Using ADB (Manual)**
```powershell
$env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"

# Verify device is connected
& "$env:ANDROID_HOME\platform-tools\adb.exe" devices

# Install APK
& "$env:ANDROID_HOME\platform-tools\adb.exe" install -r "app\build\outputs\apk\debug\app-debug.apk"
```

**Expected Output:**
```
Success
```

---

### Step 5: Verify Installation

```powershell
# List installed apps (OP should be listed as com.oneplus.op)
$env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"
& "$env:ANDROID_HOME\platform-tools\adb.exe" shell pm list packages | Select-String "com.oneplus"
```

---

## Troubleshooting

### Problem: "gradlew.bat is not recognized"
**Solution:**
- Verify you're in the correct directory: `c:\Users\MOHIT BAJIYA\OneDrive\New Folder\vs.code\OP-Assistant`
- Try: `powershell -ExecutionPolicy Bypass -File setup-and-build.bat`

### Problem: "JAVA_HOME is not set"
**Solution:**
```powershell
# Check Java installation
java -version

# If not found, reinstall Java and restart PowerShell
```

### Problem: "Android SDK not found"
**Solution:**
```powershell
# Set ANDROID_HOME temporarily
$env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"

# Verify it exists
Test-Path $env:ANDROID_HOME
```

### Problem: "Device not found" when installing
**Solution:**
1. Check USB connection
2. Enable USB Debugging on phone
3. Restart adb: 
   ```powershell
   $env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"
   & "$env:ANDROID_HOME\platform-tools\adb.exe" kill-server
   & "$env:ANDROID_HOME\platform-tools\adb.exe" start-server
   ```

### Problem: Build fails with "compileSdkVersion not found"
**Solution:**
Make sure Android SDK 34 is installed:
```powershell
$env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"
& "$env:ANDROID_HOME\cmdline-tools\latest\bin\sdkmanager.bat" "platforms;android-34"
```

---

## What to Do After Installation

### 1. Set OP as Default Assistant
- On your OnePlus device:
  - Settings → Apps & Notifications → App Permissions
  - Find "OP Assistant"
  - Set as default voice assistant

### 2. Test the Application
- Long-press power button (or say "Hey OP")
- Speak a command like:
  - "Call mom"
  - "Open Instagram"
  - "Send a message"
  - "Set an alarm"

### 3. Backend Server Status
- The Python backend should still be running on `localhost:8765`
- Check logs: `python test_backend.py` should show responses

---

## Advanced: Uninstall and Reinstall

```powershell
$env:ANDROID_HOME = "$env:USERPROFILE\AppData\Local\Android\sdk"

# Uninstall
& "$env:ANDROID_HOME\platform-tools\adb.exe" uninstall com.oneplus.op

# Reinstall
.\gradlew.bat installDebug
```

---

## Resources

- **Android Documentation:** https://developer.android.com/docs
- **Gradle Wrapper:** https://gradle.org/releases/
- **Android SDK:** https://developer.android.com/studio/releases/platforms
- **OnePlus Developer:** https://www.oneplus.com/
- **GitHub Issues:** Report issues in project repository

---

**Estimated Time:** 15-30 minutes (depending on download speeds)

Need help? Check the errors printed during build and refer to the troubleshooting section above.
