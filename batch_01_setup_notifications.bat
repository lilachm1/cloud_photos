@echo off
echo.
echo [SETUP] Checking Teams notification permission...

for /f "delims=" %%i in ('adb shell dumpsys package com.microsoft.teams ^| findstr "POST_NOTIFICATIONS" ^| findstr "granted=true"') do set STATUS=%%i

if defined STATUS (
    echo [SETUP] Teams notifications are enabled - disabling...
    adb shell pm revoke com.microsoft.teams android.permission.POST_NOTIFICATIONS
    echo [SETUP] Teams notifications disabled successfully.
) else (
    echo [SETUP] Teams notifications already disabled - no action needed.
)

adb shell input keyevent KEYCODE_HOME
adb shell input keyevent KEYCODE_BACK
echo [SETUP] Done.
echo.
