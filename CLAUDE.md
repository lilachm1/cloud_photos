# Cloud Photos Automation Tests

## Project Info
- **Path:** C:\Automation\cloud_photos_automation_new
- **App ID:** com.unplugged.store (tests use UP Account to login, then test Cloud Photos)
- **Maestro Path:** C:\maestro\maestro\bin\maestro.bat

## Test Fixes

### Setup Script for Teams Notifications (2026-05-25)
- **Added:** `batch_01_setup_notifications.bat` — checks Teams notification permission via ADB, disables if enabled
- **Updated:** `run_all_batches.bat` — calls setup script once before all batches (always runs regardless of start batch)
- **ADB command used:** `adb shell pm revoke com.microsoft.teams android.permission.POST_NOTIFICATIONS`
- Presses Home + Back on device after completing
- Does NOT trigger Maestro failure flow (pure ADB, no Maestro)

### Batch Sequential Run Fix (2026-05-03)
- **Issue:** Tests pass individually but fail when run in sequence via `run_all_batches.bat`
- **Root cause:** App state from previous tests affects subsequent tests (e.g., user still logged in)
- **Fix:** Added `- clearState` to all batch files (batch_01 through batch_17) to clear app data before each test
- **Files updated:** All 17 batch wrapper files
- **Result:** Tests now work correctly when run sequentially

### Test 03 Coordinate Fixes (2026-05-03)
- **File:** `03_main_menu_general_menu.yaml`
- **Issue 1:** Birthday toggle not clicking at `(86%, 47%)`
  - **Fix:** Changed to `(86%, 46%)` based on hierarchy analysis
  - **Hierarchy bounds:** [857,1064][996,1157] → center at 46.3%
- **Issue 2:** Back button at `(28%, 97%)` didn't navigate back from Notifications screen
  - **Fix:** Changed to `(7%, 7%)` to tap app-level back arrow (top-left)
  - **Previous:** Was tapping system nav button at bottom
  - **New:** Taps app back arrow at bounds [0,96][144,240]
- **Status:** ✅ Test 03 now passes completely

### run_all_batches.bat Fixes (2026-05-03)
- **Issue 1:** Wrong PROJECT_DIR path
  - **Was:** `C:\Automation\cloud_photos_automation_temp`
  - **Fixed:** `C:\Automation\cloud_photos_automation_new`
- **Issue 2:** Missing test file
  - **Added:** Batch 19 for `registers_new_user_for_ test.yaml`
  - **Updated:** Batch count from 18 to 19
- **Note:** batch_18_test_15.yaml referenced but doesn't exist (test file missing)

### run_all_batches.bat — Failure Recovery + Report (2026-05-18)
- **Old behavior:** Script stopped on first failure
- **New behavior:** On failure → clears UP Account data → runs cleanup navigation → continues to next test
- **Clear command:** `adb shell pm clear com.unplugged.account`
- **Cleanup flow:** `cleanup_after_failure.yaml` — navigates device back to clean state after clearing account data:
  1. Home → Back → swipe UP → tap UP Account
  2. Allow permission (optional)
  3. Enter password `Lilach123!` → Continue
  4. Home → swipe UP → tap Cloud Photos → Back → Home
- **Report:** Saved to `test_report.txt` in project folder at end of run, overwritten on every run
- **Note:** Output redirection was removed — tests run with live terminal output to avoid false failures
- **Files in project related to this feature:**
  - `cleanup_after_failure.yaml` — post-failure navigation flow (active)
  - `extract_failure.ps1` — no longer used, can be deleted
  - `run_tests_with_report.ps1` — no longer used, can be deleted
  - `test_report.txt` — auto-generated report, overwritten on every run

### UP Account Migration (2026-04-30)
- **Change:** All tests now use UP Account for login/logout (previously App Center)
- **Key fixes applied to test 02:**
  - Added `hideKeyboard` after password input
  - Changed back button from text to system UI ID: `com.android.systemui:id/back`
  - Removed Account data clearing section
  - Added navigation (Home + swipe UP) before UP Account login
  - Updated logout to use UP Account ID: `com.unplugged.account:id/logout_account_wrapper`
- **Status:** Need to apply these fixes to all 22 test files

### Batch Files appId Fix (2026-03-18)
- **Issue:** All batch files had `appId: com.unplugged.photos` but test files use `appId: com.unplugged.store`
- **Fix:** Changed all 18 batch files from `com.unplugged.photos` to `com.unplugged.store`
- **Affected files:** batch_01 through batch_18

### 01_main_menu_element_display_and_text_updated.yaml
- Fixed: Changed version assertion from hardcoded `"Version: 1.2.138"` to regex `"Version: \\d+\\.\\d+\\.\\d+"` for flexible version matching

### 10_registers__new_user_backup.yaml
- Fixed: Changed version assertion from hardcoded `"Version: 1.2.138"` to regex `"Version: \\d+\\.\\d+\\.\\d+"` for flexible version matching

### 05_main_menu_support.yaml (2026-05-18)
- Changed `assertVisible: "Support for your\nUP Phone"` → `assertVisible: "Get Support"`
- Added extra `tapOn: "Back"` after the first Back tap (two Back taps total before swipe UP)

### 12_remove_sentry_tracker_from_up_photos.yaml (2026-05-18)
- Removed login flow (lines 8-22) — test now starts directly at Antivirus launch
- Added `tapOn: "Home"` before swipe UP to ensure home screen before opening Antivirus
- Changed `tapOn: "Get Started"` → `tapOn: "Start Scan"`
- Removed duplicate `tapOn: "Start Scan"` (was line 17)
- Removed logout flow (lines 56-69) — test now ends after `assertNotVisible: "Cloud Photos"`

### Tests 14a, 14b, 14c — Logout Swipe Fix (2026-05-18)
- **Files:** `14a_gallery_view_when_click_on_a_photo_verify_top_menu.yaml`, `14b_...bottom_action_bar.yaml`, `14c_...bottom_action_bar.yaml`
- **Issue:** Logout flow failed — could not reach the Logout button
- **Fix:** Added one extra `swipe: direction: UP` before `tapOn: "Logout"` in all three files

### Test 03 — Optional ALLOW Tap Fix (2026-05-18)
- **File:** `03_main_menu_general_menu.yaml`
- **Issue:** After toggling Birthdays ON, an ALLOW permission popup sometimes appears and blocks the next step
- **Fix:** Uncommented the ALLOW tap (line 87) and made it optional — taps if it appears, skips if not
- **Syntax used:**
  ```yaml
  - tapOn:
      text: "ALLOW"
      optional: true
  ```

## Debugging Tips

### Using Maestro Studio for Coordinate Discovery
1. Run `maestro studio` to open interactive mode
2. Test tap coordinates in real-time: `- tapOn: point: "X%,Y%"`
3. Use `maestro hierarchy` to get UI element bounds and IDs
4. Calculate percentage from pixel bounds: `(pixel / screen_dimension) * 100`
5. Example for 1080x2400 screen:
   - Element at [857,1064][996,1157]
   - Center X: (857+996)/2 = 926.5px → 926.5/1080 = 85.8% ≈ 86%
   - Center Y: (1064+1157)/2 = 1110.5px → 1110.5/2400 = 46.3% ≈ 46%

### Common Issues
- **Tests pass alone but fail in batch:** Add `- clearState` to batch wrapper files
- **Element not found:** Check debug screenshots in `C:\Users\andre\.maestro\tests\`
- **Tap not working:** Use Maestro Studio to verify coordinates, or use `maestro hierarchy` to find element IDs

## Batch Files (19 batches)

| Batch File | Test |
|------------|------|
| batch_01_setup_notifications.bat | **Setup - always runs first:** ADB check/disable Teams notifications |
| batch_01_test_01.yaml | 01 - Main Menu Element Display |
| batch_02_test_02.yaml | 02 - Main Menu Backup Security |
| batch_03_test_03.yaml | 03 - Main Menu General |
| batch_04_test_04.yaml | 04 - Main Menu Theme About |
| batch_05_test_05.yaml | 05 - Main Menu Support |
| batch_06_test_06.yaml | 06 - Login Premium User |
| batch_07_test_07.yaml | 07 - Login Basic User Storage Limit |
| batch_08_test_08.yaml | 08 - Login Basic User |
| batch_09_test_09.yaml | 09 - Permission Popup Allow All |
| batch_10_test_09a.yaml | 09a - Permission Select Photos Videos |
| batch_11_test_09b.yaml | 09b - Permission Dont Allow |
| batch_12_test_10.yaml | 10 - Register New User Backup |
| batch_13_test_12.yaml | 12 - Remove Sentry Tracker |
| batch_14_test_13.yaml | 13 - Offline Error Handling |
| batch_15_test_14a.yaml | 14a - Gallery View Top Menu |
| batch_16_test_14b.yaml | 14b - Gallery View Bottom Action Bar |
| batch_17_test_14c.yaml | 14c - Gallery View Bottom Action Bar Part 2 |
| batch_18_test_15.yaml | 15 - Gallery Redirect User Not Connected ⚠️ **MISSING** |
| registers_new_user_for_ test.yaml | Register New User (Batch 19) |

**Notes:**
- All batch files include `- clearState` to ensure clean app state between tests
- batch_18_test_15.yaml is referenced but test file doesn't exist yet

## Run Commands

```bash
# Run all batches (1-17) — continues on failure, clears account data, shows report at end
run_all_batches.bat

# Start from specific batch (e.g., batch 5)
run_all_batches.bat 5

# Run single batch
maestro test "C:\Automation\cloud_photos_automation_new\batch_01_test_01.yaml"

# Run single test directly
maestro test "C:\Automation\cloud_photos_automation_new\01_main_menu_element_display_and_text_updated.yaml"
```

## Test Results (2026-02-22)

| Test | Status |
|------|--------|
| 01_main_menu_element_display | PASSED |
| 02_main_menu_backup_security | PASSED |
| 03_main_menu_general | PASSED |
| 04_main_menu_theme_about | PASSED |
| 05_main_menu_support | PASSED |
| 06_login_premium_user | PASSED |
| 07_login_basic_user_storage_limit | PASSED |
| 08_login_basic_user | PASSED |
| 09_grand_permission_popup_first_login_allow_all | PASSED |
| 09a_grand_permission_select_photos_videos | PASSED |
| 09b_grand_permission_dont_allow | PASSED |
| 10_registers__new_user_backup | PASSED |
| 12_remove_sentry_tracker | PASSED |
| 13_offline_error_handling | PASSED |
| 14a_gallery_view_top_menu | PASSED |
| 14b_gallery_view_bottom_action_bar | PASSED |
| 14c_gallery_view_bottom_action_bar | PASSED |
| 15_gallery_redirect_not_connected | PASSED |
