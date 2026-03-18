# Cloud Photos Automation Tests

## Project Info
- **Path:** C:\Automation\cloud_photos_automation_temp
- **App ID:** com.unplugged.store (tests use App Center to login, then test Cloud Photos)
- **Maestro Path:** C:\maestro\maestro\bin\maestro.bat

## Test Fixes

### Batch Files appId Fix (2026-03-18)
- **Issue:** All batch files had `appId: com.unplugged.photos` but test files use `appId: com.unplugged.store`
- **Fix:** Changed all 18 batch files from `com.unplugged.photos` to `com.unplugged.store`
- **Affected files:** batch_01 through batch_18

### 01_main_menu_element_display_and_text_updated.yaml
- Fixed: Changed version assertion from hardcoded `"Version: 1.2.138"` to regex `"Version: \\d+\\.\\d+\\.\\d+"` for flexible version matching

### 10_registers__new_user_backup.yaml
- Fixed: Changed version assertion from hardcoded `"Version: 1.2.138"` to regex `"Version: \\d+\\.\\d+\\.\\d+"` for flexible version matching

## Batch Files (18 batches)

| Batch File | Test |
|------------|------|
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
| batch_18_test_15.yaml | 15 - Gallery Redirect User Not Connected |

**Note:** `registers_new_user_for_ test.yaml` is excluded from batches (used for test setup only)

## Run Commands

```bash
# Run all batches
run_all_batches.bat

# Start from specific batch (e.g., batch 5)
run_all_batches.bat 5

# Run single batch
maestro test "C:\Automation\cloud_photos_automation_temp\batch_01_test_01.yaml"

# Run single test directly
maestro test "C:\Automation\cloud_photos_automation_temp\01_main_menu_element_display_and_text_updated.yaml"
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
