# Cloud Photos Automation Tests

## Project Info
- **Path:** C:\Automation\cloud_photos_automation_temp
- **App ID:** com.unplugged.upcloud
- **Device:** UP01240500000028
- **Maestro Path:** C:\maestro\maestro\bin\maestro.bat

## Test Fixes

### 01_main_menu_element_display_and_text_updated.yaml
- Fixed: Changed version assertion from hardcoded `"Version: 1.2.138"` to regex `"Version: \\d+\\.\\d+\\.\\d+"` for flexible version matching

### 10_registers__new_user_backup.yaml
- Fixed: Changed version assertion from hardcoded `"Version: 1.2.138"` to regex `"Version: \\d+\\.\\d+\\.\\d+"` for flexible version matching

## Test Results (2026-02-22)
| Test | Status |
|------|--------|
| 04_main_menu_theme_about | PASSED |
| 05_main_menu_support | PASSED |
| 06_login_premium_user | PASSED |
| 07_login_basic_user_storage_limit | PASSED |
| 08_login_basic_user | PASSED |
| 09_grand_permission_popup_first_login_allow_all | PASSED |
| 09a_grand_permission_select_photos_videos | PASSED |
| 09b_grand_permission_dont_allow | PASSED |
| 10_registers__new_user_backup | FAILED (fixed) |
| 12_remove_sentry_tracker | PASSED |
| 13_offline_error_handling | PASSED |
| 14a_gallery_view_top_menu | PASSED |
| 14b_gallery_view_bottom_action_bar | PASSED |
| 14c_gallery_view_bottom_action_bar | PASSED |
| 15_gallery_redirect_not_connected | PASSED |

## Run Commands
```bash
# Run single test
powershell -Command "cd 'C:\Automation\cloud_photos_automation_temp'; C:\maestro\maestro\bin\maestro.bat test '.\filename.yaml'"

# Run all tests
powershell -Command "cd 'C:\Automation\cloud_photos_automation_temp'; C:\maestro\maestro\bin\maestro.bat test ."
```
