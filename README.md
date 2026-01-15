# Minimal-Todo Mobile App Test Automation

This project contains automated test scripts for the Minimal-Todo Android application using Robot Framework and Appium.

## Project Structure

```
robot-test-script/
├── testcase/                      # Test case files
│   └── test_minimal_todo.robot    # Main test suite
├── keywords/
│   ├── features/                  # Feature-level keywords (business logic)
│   │   ├── todo_feature.robot
│   │   └── settings_feature.robot
│   └── pages/                     # Page object keywords
│       ├── main_page.robot
│       ├── add_todo_page.robot
│       ├── settings_page.robot
│       └── about_page.robot
├── resources/
│   ├── import/                    # Central import file
│   │   └── import.robot
│   ├── lib/                       # Common libraries
│   │   └── appcommon.robot
│   ├── locator/                   # Element locators
│   │   ├── main_screen_locator.yaml
│   │   ├── add_todo_locator.yaml
│   │   ├── settings_locator.yaml
│   │   └── about_locator.yaml
│   ├── settings/                  # Configuration files
│   │   └── android_config.yaml
│   └── testdata/                  # Test data
│       └── testdata.yaml
├── requirement.txt                # Python dependencies
└── README.md                      # This file
```

## Prerequisites

### 1. Install Required Software

- **Python 3.8+**: [Download Python](https://www.python.org/downloads/)
- **Java JDK 8+**: Required for Appium
- **Node.js and npm**: [Download Node.js](https://nodejs.org/)
- **Android Studio**: For Android SDK and emulator
- **Appium Server**: Install via npm

### 2. Install Appium

```bash
npm install -g appium
appium driver install uiautomator2
```

### 3. Set Up Android SDK

1. Install Android Studio
2. Set up Android SDK
3. Add to environment variables:
   - `ANDROID_HOME=/path/to/android/sdk`
   - `PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools`

### 4. Install Python Dependencies

```bash
cd robot-test-script
pip install -r requirement.txt
```

## Configuration

### 1. Android Device Configuration

Edit `resources/settings/android_config.yaml` to match your device:

```yaml
PLATFORM_VERSION: "13.0"        # Your Android version
DEVICE_NAME: Android Emulator   # Your device/emulator name
APP_PATH: /path/to/minimal-todo.apk
```

### 2. Get APK File

Download or build the Minimal-Todo APK:

**Option 1: Download from GitHub Releases**
- Visit https://github.com/avjinder/Minimal-Todo/releases

**Option 2: Build from source**
```bash
git clone https://github.com/avjinder/Minimal-Todo.git
cd Minimal-Todo
./gradlew assembleDebug
# APK will be in app/build/outputs/apk/debug/
```

Place the APK in the appropriate location and update `APP_PATH` in config.

### 3. Connect Android Device

**For Physical Device:**
1. Enable Developer Options
2. Enable USB Debugging
3. Connect via USB
4. Verify: `adb devices`

**For Emulator:**
1. Start Android emulator from Android Studio
2. Verify: `adb devices`

### 4. Get Device Information

```bash
# Get device name
adb devices

# Get Android version
adb shell getprop ro.build.version.release

# Get package and activity name (if app is running)
adb shell dumpsys window | grep -E 'mCurrentFocus'
```

## Running Tests

### 1. Start Appium Server

In a separate terminal:
```bash
appium
```

The server should start on `http://localhost:4723`

### 2. Run All Tests

```bash
cd robot-test-script
robot testcase/test_minimal_todo.robot
```

### 3. Run Specific Test Cases

**By tag:**
```bash
# Run smoke tests only
robot -i smoke testcase/test_minimal_todo.robot

# Run high priority tests
robot -i high_priority testcase/test_minimal_todo.robot
```

**By test case name:**
```bash
robot -t "TC_01*" testcase/test_minimal_todo.robot
```

### 4. Run with Output Directory

```bash
robot -d results testcase/test_minimal_todo.robot
```

### 5. Run with Variables Override

```bash
robot --variable DEVICE_NAME:"Pixel 5" --variable PLATFORM_VERSION:"12.0" testcase/test_minimal_todo.robot
```

## Test Reports

After test execution, Robot Framework generates:

- **report.html**: High-level test report
- **log.html**: Detailed test execution log
- **output.xml**: Machine-readable results

Open `report.html` in a browser to view results.
