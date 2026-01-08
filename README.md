# UP Photos Automation Testing with Maestro

## Table of Contents
- [Why Maestro?](#why-maestro)
- [Prerequisites](#prerequisites)
- [Installation Guide](#installation-guide)
  - [Windows Installation](#windows-installation)
  - [macOS Installation](#macos-installation)
- [Getting Started](#getting-started)
- [Running Tests](#running-tests)
  - [Windows](#running-tests-on-windows)
  - [macOS](#running-tests-on-macos)
- [Maestro Studio](#maestro-studio)
- [Test Capabilities](#test-capabilities)

---

## Why Maestro?

We chose **Maestro** over traditional automation frameworks like Python with Pytest for several key reasons:

### 1. **Flutter App Compatibility**
- UP Photos is built with **Flutter**, which creates a unique challenge for traditional automation tools
- Python-based tools like Selenium or Appium struggle with Flutter apps because:
  - Flutter renders UI with its own engine (Skia), not native Android/iOS components
  - Traditional element selectors (XPath, CSS) don't work well with Flutter widgets
  - Flutter's UI hierarchy is different from native apps

### 2. **Maestro's Advantages for Flutter**
- **Built for mobile-first**: Specifically designed for iOS and Android app testing
- **Flutter-friendly**: Works seamlessly with Flutter's rendering engine
- **Simple syntax**: Uses YAML files - easy to read, write, and maintain
- **No compilation needed**: Tests run immediately without building test suites
- **Visual feedback**: Maestro Studio provides real-time visual testing interface
- **Cross-platform**: Same tests work on both Android and iOS

### 3. **Faster Development**
- Write tests in plain YAML - no complex programming required
- Instant feedback with Maestro Studio
- Less setup and configuration compared to Python + Appium
- Built-in waiting mechanisms - handles timing issues automatically

---

## Prerequisites

### Windows
- **Windows 10/11** (64-bit)
- **Android device** with USB debugging enabled
- **USB cable** to connect phone to computer
- **Admin rights** on your computer

### macOS
- **macOS 10.15** (Catalina) or later
- **Android device** with USB debugging enabled (or iOS device for iOS testing)
- **USB cable** to connect phone to computer
- **Homebrew** (recommended for easy installation)

---

## Installation Guide

## Windows Installation

### Installing Maestro on Windows

#### Option 1: Using Chocolatey (Recommended)

1. **Install Chocolatey** (if not already installed):
   - Open PowerShell as Administrator
   - Run:
     ```powershell
     Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
     ```

2. **Install Maestro**:
   ```powershell
   choco install maestro
   ```

3. **Verify installation**:
   ```cmd
   maestro --version
   ```

#### Option 2: Manual Installation

1. Download Maestro from: https://maestro.mobile.dev
2. Extract to a folder (e.g., `C:\maestro`)
3. Add to system PATH:
   - Right-click "This PC" → Properties → Advanced System Settings
   - Click "Environment Variables"
   - Edit "Path" under System Variables
   - Add the Maestro folder path
   - Click OK to save

4. **Verify installation**:
   ```cmd
   maestro --version
   ```

### Installing ADB on Windows

#### Option 1: Install Android SDK Platform Tools (Recommended)

1. **Download Platform Tools**:
   - Go to: https://developer.android.com/studio/releases/platform-tools
   - Download "SDK Platform-Tools for Windows"

2. **Extract the ZIP file**:
   - Extract to a permanent location (e.g., `C:\platform-tools`)

3. **Add to System PATH**:
   - Right-click "This PC" → Properties → Advanced System Settings
   - Click "Environment Variables"
   - Edit "Path" under System Variables
   - Add: `C:\platform-tools` (or your extraction path)
   - Click OK to save

4. **Verify installation**:
   ```cmd
   adb version
   ```

#### Option 2: Using Chocolatey

```powershell
choco install adb
```

---

## macOS Installation

### Installing Maestro on macOS

#### Option 1: Using Homebrew (Recommended)

1. **Install Homebrew** (if not already installed):
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. **Install Maestro**:
   ```bash
   brew tap mobile-dev-inc/tap
   brew install maestro
   ```

3. **Verify installation**:
   ```bash
   maestro --version
   ```

#### Option 2: Using curl

```bash
curl -Ls "https://get.maestro.mobile.dev" | bash
```

After installation, add Maestro to your PATH by adding this to your `~/.zshrc` or `~/.bash_profile`:
```bash
export PATH="$PATH:$HOME/.maestro/bin"
```

Then reload your shell:
```bash
source ~/.zshrc  # or source ~/.bash_profile
```

**Verify installation**:
```bash
maestro --version
```

### Installing ADB on macOS

#### Option 1: Using Homebrew (Recommended)

```bash
brew install android-platform-tools
```

**Verify installation**:
```bash
adb version
```

#### Option 2: Manual Installation

1. **Download Platform Tools**:
   - Go to: https://developer.android.com/studio/releases/platform-tools
   - Download "SDK Platform-Tools for Mac"

2. **Extract and move to a permanent location**:
   ```bash
   unzip platform-tools-*.zip
   sudo mv platform-tools /usr/local/
   ```

3. **Add to PATH** (add to `~/.zshrc` or `~/.bash_profile`):
   ```bash
   export PATH="$PATH:/usr/local/platform-tools"
   ```

4. **Reload shell and verify**:
   ```bash
   source ~/.zshrc
   adb version
   ```

---

## Getting Started

### 1. Enable USB Debugging on Your Android Device

1. Go to **Settings** → **About Phone**
2. Tap **Build Number** 7 times to enable Developer Mode
3. Go back to **Settings** → **Developer Options**
4. Enable **USB Debugging**
5. Connect your phone via USB
6. Accept the "Allow USB debugging" popup on your phone

### 2. Verify Device Connection

**Windows CMD or macOS Terminal**:

```bash
adb kill-server
adb start-server
adb devices
```

You should see:
```
List of devices attached
ABC123XYZ    device
```

If it says "unauthorized":
- Check your phone screen for a popup
- Tap "Allow" or "Trust this computer"
- Run `adb devices` again

---

## Running Tests

### Running Tests on Windows

#### Method 1: Run from Command Line

1. **Open CMD** (Command Prompt)

2. **Navigate to your test folder**:
   ```cmd
   cd C:\path\to\your\tests
   ```

3. **Run a test**:
   ```cmd
   maestro test 12-remove_sentry_tracker_from_up_photos.yaml
   ```

4. **Run all tests in a folder**:
   ```cmd
   maestro test .
   ```

#### Method 2: Run Specific Tests

```cmd
# Run a specific test
maestro test 01_main_menu_element_display_and_text.yaml

# Run with verbose output
maestro test --debug 12-remove_sentry_tracker_from_up_photos.yaml
```

---

### Running Tests on macOS

#### Method 1: Run from Terminal

1. **Open Terminal**

2. **Navigate to your test folder**:
   ```bash
   cd /path/to/your/tests
   ```

3. **Run a test**:
   ```bash
   maestro test 12-remove_sentry_tracker_from_up_photos.yaml
   ```

4. **Run all tests in a folder**:
   ```bash
   maestro test .
   ```

#### Method 2: Run Specific Tests

```bash
# Run a specific test
maestro test 01_main_menu_element_display_and_text.yaml

# Run with verbose output
maestro test --debug 12-remove_sentry_tracker_from_up_photos.yaml

# Run with HTML report
maestro test --format html 12-remove_sentry_tracker_from_up_photos.yaml
```

---

## Maestro Studio

Maestro Studio provides a **visual interface** for creating and debugging tests.

### Launching Maestro Studio

#### Windows

1. **Open a new CMD window**

2. **Run**:
   ```cmd
   maestro studio
   ```

3. A browser window will automatically open at: `http://localhost:9999`

4. **Keep the CMD window open** while using Studio!

#### macOS

1. **Open a new Terminal window**

2. **Run**:
   ```bash
   maestro studio
   ```

3. A browser window will automatically open at: `http://localhost:9999`

4. **Keep the Terminal window open** while using Studio!

### Alternative: Open Browser Manually

If the browser doesn't open automatically:
1. Open your web browser
2. Navigate to: `http://localhost:9999`

### Using Maestro Studio

- **Record actions**: Interact with your app and Maestro captures the steps
- **Live testing**: See results in real-time
- **Element inspection**: Find IDs and properties of UI elements
- **Debug tests**: Step through tests and see what fails

---

## Test Capabilities

Maestro can automate:

✅ **Taps** - Button clicks, menu selections  
✅ **Text Input** - Forms, search bars, login fields  
✅ **Swipes** - Scrolling, swiping between screens  
✅ **App Launch** - Opening specific apps  
✅ **Assertions** - Verify text/elements appear or don't appear  
✅ **Waits** - Wait for elements to load  
✅ **Back/Home buttons** - Navigation actions  
✅ **Screenshots** - Capture screen at any point  
✅ **Long Press** - Hold buttons, open context menus  

---

## Project Structure

```
project/
├── tests/
│   ├── 01_main_menu_element_display_and_text.yaml
│   ├── 12-remove_sentry_tracker_from_up_photos.yaml
│   └── ... other test files
├── README.md
└── ... other project files
```

---

## Troubleshooting

### Device Not Detected (Windows & macOS)
```bash
adb kill-server
adb start-server
adb devices
```
- Make sure USB debugging is enabled
- Try a different USB cable
- Check phone screen for authorization popup
- **macOS only**: You may need to install Google USB Driver

### Maestro Command Not Found

**Windows**:
- Verify Maestro is in your system PATH
- Restart CMD after adding to PATH
- Run `maestro --version` to verify

**macOS**:
- Make sure you added Maestro to PATH in `~/.zshrc` or `~/.bash_profile`
- Run `source ~/.zshrc` to reload
- Verify with `maestro --version`

### Test Fails to Find Element
- Use Maestro Studio to inspect element IDs
- Increase timeout values
- Add `waitForAnimationToEnd` before assertions

### Permission Issues on macOS
If you get permission errors:
```bash
sudo maestro test your-test.yaml
```
Or grant Terminal full disk access:
- System Preferences → Security & Privacy → Privacy → Full Disk Access
- Add Terminal to the list

---

## Additional Resources

- **Maestro Documentation**: https://maestro.mobile.dev/
- **GitHub Issues**: https://github.com/mobile-dev-inc/maestro/issues
- **Community Discord**: https://discord.gg/maestro

---

## Notes

- Always keep your phone unlocked during test execution
- Tests run faster with animations disabled on your device (Developer Options → Animation Scale → Off)
- Use Maestro Studio for debugging failing tests
- **macOS users**: You can test both Android and iOS devices!

---

**Happy Testing! 🎉**
