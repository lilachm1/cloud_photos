UP PHOTOS - AUTOMATION TESTS
=============================

Maestro automation tests for the UP Photos (Cloud Photos) app.

WHAT IS MAESTRO?
----------------
Maestro is a mobile test automation framework that uses ADB to control the
Android device. Test steps are written in simple YAML files.

WHY MAESTRO OVER APPIUM?
------------------------
1. Easy setup        - one install command, no server to run
2. Simple to write   - YAML steps, no coding knowledge needed
3. Easy to read      - anyone on the team can understand the tests
4. No boilerplate    - no test classes, no driver setup, just the steps
5. Smart waiting     - automatically waits for elements, no manual delays
6. Visual debugger   - Maestro Studio lets you see the app live and build tests
7. Runs instantly    - no compilation or build step needed
8. Flexible          - can combine with Python scripts for complex cases

APPIUM VS MAESTRO EXAMPLE (same test - tap LOGIN and verify):
-------------------------------------------------------------
Appium (Python):                    Maestro (YAML):
  driver = webdriver.Remote(...)      - tapOn: "LOGIN"
  btn = driver.find_element(          - assertVisible: "UP Photos"
      AppiumBy.ACCESSIBILITY_ID,
      "LOGIN")
  btn.click()
  result = driver.find_element(
      AppiumBy.ACCESSIBILITY_ID,
      "UP Photos")
  self.assertTrue(result.is_displayed())

TABLE OF CONTENTS
-----------------
1. Project Overview
2. Prerequisites
3. Installation
4. App & Device Configuration
5. Running Tests
6. Test Files
7. Batch Run Files
8. Troubleshooting
9. Notes

=============================

1. PROJECT OVERVIEW
-------------------

This project contains Maestro YAML-based automation tests for the UP Photos
(Cloud Photos) app. Tests cover the main menu, login flows, permissions,
user registration, offline error handling, and gallery views.

App ID    : com.unplugged.store
App Name  : UP Photos
Framework : Maestro (YAML-based mobile testing)
Platform  : Android

NOTE: Tests use UP Account to log in, then navigate to and test Cloud Photos.

=============================

2. PREREQUISITES
----------------

- Windows 10/11 (64-bit)
- Android device with USB debugging enabled
- USB cable to connect phone to computer
- Maestro installed at: C:\maestro\maestro\bin\maestro.bat
- ADB (Android Debug Bridge) installed and in PATH

=============================

3. INSTALLATION
---------------

INSTALL MAESTRO (Windows)

Option 1 - Chocolatey (Recommended):
  choco install maestro

Option 2 - Manual:
  Download from https://maestro.mobile.dev
  Extract to C:\maestro
  Add C:\maestro\maestro\bin to system PATH

Verify:
  maestro --version

INSTALL ADB (Windows)

Option 1 - Chocolatey:
  choco install adb

Option 2 - Manual:
  Download SDK Platform Tools from https://developer.android.com/studio/releases/platform-tools
  Extract to C:\platform-tools
  Add C:\platform-tools to system PATH

Verify:
  adb version

=============================

4. APP & DEVICE CONFIGURATION
------------------------------

Maestro exe : C:\maestro\maestro\bin\maestro.bat

Enable USB Debugging on device:
  1. Settings > About Phone > tap Build Number 7 times
  2. Settings > Developer Options > enable USB Debugging
  3. Connect via USB and accept the "Allow USB Debugging" popup

Verify device connection:
  adb kill-server
  adb start-server
  adb devices

Debug screenshots saved to:
  C:\Users\LilachMor\.maestro\tests\

=============================

5. RUNNING TESTS
----------------

Run a single test:
  maestro test "01_main_menu_element_display_and_text_updated.yaml"

Run all batches from the beginning:
  run_all_batches.bat

Run all batches starting from a specific batch:
  run_all_batches.bat 5

Run a single batch:
  maestro test "batch_01_test_01.yaml"

Get UI hierarchy (for debugging):
  maestro hierarchy > C:\Users\LilachMor\hierarchy_debug.txt

Launch Maestro Studio (visual debugger):
  maestro studio
  Then open: http://localhost:9999

NOTE: All batch files include clearState to reset app data before each test.
This ensures tests run correctly in sequence.

=============================

6. TEST FILES
-------------

Test 01 - Main Menu Element Display and Text
  File  : 01_main_menu_element_display_and_text_updated.yaml
  What  : Verifies all main menu elements and text are displayed correctly
  Note  : Version assertion uses regex (Version: \d+\.\d+\.\d+) for flexibility

Test 02 - Main Menu Backup, Security Menu
  File  : 02_main_menu_backup_menu_security_menu.yaml
  What  : Verifies Backup and Security menu sections

Test 03 - Main Menu General Menu
  File  : 03_main_menu_general_menu.yaml
  What  : Verifies General menu options including birthday toggle and notifications
  Note  : Birthday toggle at (86%,46%), back button at (7%,7%)

Test 04 - Main Menu Theme and About
  File  : 04_main_menu_theme_about.yaml
  What  : Verifies Theme settings and About section

Test 05 - Main Menu Support
  File  : 05_main_menu_support.yaml
  What  : Verifies Support menu

Test 06 - Login Premium User
  File  : 06_login_premium_user.yaml
  What  : Login flow for a premium user

Test 07 - Login Basic User Storage Limit
  File  : 07_login_basic_user_storage_limit.yaml
  What  : Login flow for basic user and verifies storage limit behavior

Test 08 - Login Basic User
  File  : 08_login_basic_user.yaml
  What  : Login flow for a basic user

Test 09 - Grant Permission Popup - Allow All
  File  : 09_grand_permission_popup_first_login_allow_all.yaml
  What  : Handles permission popup on first login - selects Allow All

Test 09a - Grant Permission - Select Photos/Videos
  File  : 09a_grand_permission_select_photos_videos.yaml
  What  : Handles permission popup - selects specific photos/videos

Test 09b - Grant Permission - Don't Allow
  File  : 09b_grand_permission_dont_allow.yaml
  What  : Handles permission popup - selects Don't Allow

Test 10 - Register New User Backup
  File  : 10_registers__new_user_backup.yaml
  What  : Registers a new user and verifies backup functionality

Test 12 - Remove Sentry Tracker
  File  : 12_remove_sentry_tracker_from_up_photos.yaml
  What  : Verifies Sentry tracker is removed from UP Photos

Test 13 - Offline Error Handling
  File  : 13_offline_error_handling_during_upload_legalInfo_pages.yaml
  What  : Tests error handling during upload when offline, verifies legal info pages

Test 14a - Gallery View - Top Menu
  File  : 14a_gallery_view_when_click_on_a_photo_verify_top_menu.yaml
  What  : Opens a photo and verifies top menu elements

Test 14b - Gallery View - Bottom Action Bar
  File  : 14b_gallery_view_when_click_on_a_photo_verify_bottom_action_bar.yaml
  What  : Opens a photo and verifies bottom action bar

Test 14c - Gallery View - Bottom Action Bar Part 2
  File  : 14c_gallery_view_when_click_on_a_photo_verify_bottom_action_bar.yaml
  What  : Additional gallery view bottom action bar verification

Register New User (utility)
  File  : registers_new_user_for_ test.yaml
  What  : Utility test to register a new user for use in other tests

=============================

7. BATCH RUN FILES
------------------

Batch File               Test
-----------------------  -------------------------------------------
batch_01_test_01.yaml    Test 01 - Main Menu Element Display
batch_02_test_02.yaml    Test 02 - Main Menu Backup Security
batch_03_test_03.yaml    Test 03 - Main Menu General
batch_04_test_04.yaml    Test 04 - Main Menu Theme About
batch_05_test_05.yaml    Test 05 - Main Menu Support
batch_06_test_06.yaml    Test 06 - Login Premium User
batch_07_test_07.yaml    Test 07 - Login Basic User Storage Limit
batch_08_test_08.yaml    Test 08 - Login Basic User
batch_09_test_09.yaml    Test 09 - Permission Allow All
batch_10_test_09a.yaml   Test 09a - Permission Select Photos/Videos
batch_11_test_09b.yaml   Test 09b - Permission Don't Allow
batch_12_test_10.yaml    Test 10 - Register New User Backup
batch_13_test_12.yaml    Test 12 - Remove Sentry Tracker
batch_14_test_13.yaml    Test 13 - Offline Error Handling
batch_15_test_14a.yaml   Test 14a - Gallery View Top Menu
batch_16_test_14b.yaml   Test 14b - Gallery View Bottom Action Bar
batch_17_test_14c.yaml   Test 14c - Gallery View Bottom Action Bar Part 2
batch_18_test_15.yaml    Test 15 - Gallery Redirect Not Connected (FILE MISSING)
run_all_batches.bat      All batches sequentially (1-19)

NOTE: batch_18_test_15.yaml is referenced but the test file does not exist yet.

=============================

8. TROUBLESHOOTING
------------------

DEVICE NOT DETECTED
  adb kill-server
  adb start-server
  adb devices
  - Make sure USB debugging is enabled
  - Try a different USB cable
  - Check phone for authorization popup

MAESTRO COMMAND NOT FOUND
  - Verify C:\maestro\maestro\bin is in system PATH
  - Restart CMD after adding to PATH
  - Run: maestro --version

TEST FAILS TO FIND ELEMENT
  - Run: maestro hierarchy > hierarchy.txt
  - Use Maestro Studio to inspect element IDs and coordinates
  - Add waitForAnimationToEnd before assertions

TAP NOT WORKING (coordinate-based taps)
  - Use Maestro Studio to verify coordinates
  - Run: maestro hierarchy to get element bounds
  - Calculate percentage: (pixel / screen_dimension) * 100
  - Example for 1080x2400 screen:
      Element bounds [857,1064][996,1157]
      Center X: (857+996)/2 = 926px -> 926/1080 = 86%
      Center Y: (1064+1157)/2 = 1110px -> 1110/2400 = 46%

TESTS PASS ALONE BUT FAIL IN SEQUENCE
  - Cause: app state from previous test affects next test
  - Fix: ensure clearState is in all batch wrapper files

=============================

9. NOTES
---------

- App ID is com.unplugged.store - tests log in via UP Account first
- All batch files include clearState to reset app data between tests
- Version assertions use regex (Version: \d+\.\d+\.\d+) - not hardcoded
- Debug screenshots saved to: C:\Users\LilachMor\.maestro\tests\
- batch_18_test_15.yaml test file is missing and needs to be created

=============================
