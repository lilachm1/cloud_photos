@echo off
setlocal EnableDelayedExpansion

set PROJECT_DIR=C:\Automation\cloud_photos_automation_new
set ACCOUNT_PACKAGE=com.unplugged.account
set CLEANUP_FLOW=%PROJECT_DIR%\cleanup_after_failure.yaml
set PASS_COUNT=0
set FAIL_COUNT=0
set START=%1
if "%START%"=="" set START=1
set REPORT_FILE=%PROJECT_DIR%\test_report.txt

if exist "%REPORT_FILE%" del "%REPORT_FILE%"

echo ==========================================
echo Running Cloud Photos Maestro Test Batches
echo Starting from batch: %START%
echo ==========================================

REM Setup: Always runs once before all batches
call "%PROJECT_DIR%\batch_01_setup_notifications.bat"

if %START% gtr 1 goto :batch%START%

:batch1
echo.
echo [1/17] Running: Test 01 - Main Menu Element Display...
call maestro test "%PROJECT_DIR%\batch_01_test_01.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [01/17]  Test 01 - Main Menu Element Display >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [01/17]  Test 01 - Main Menu Element Display >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch2
if %START% gtr 2 goto :batch%START%
echo.
echo [2/17] Running: Test 02 - Main Menu Backup Security...
call maestro test "%PROJECT_DIR%\batch_02_test_02.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [02/17]  Test 02 - Main Menu Backup Security >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [02/17]  Test 02 - Main Menu Backup Security >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch3
if %START% gtr 3 goto :batch%START%
echo.
echo [3/17] Running: Test 03 - Main Menu General...
call maestro test "%PROJECT_DIR%\batch_03_test_03.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [03/17]  Test 03 - Main Menu General >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [03/17]  Test 03 - Main Menu General >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch4
if %START% gtr 4 goto :batch%START%
echo.
echo [4/17] Running: Test 04 - Main Menu Theme About...
call maestro test "%PROJECT_DIR%\batch_04_test_04.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [04/17]  Test 04 - Main Menu Theme About >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [04/17]  Test 04 - Main Menu Theme About >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch5
if %START% gtr 5 goto :batch%START%
echo.
echo [5/17] Running: Test 05 - Main Menu Support...
call maestro test "%PROJECT_DIR%\batch_05_test_05.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [05/17]  Test 05 - Main Menu Support >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [05/17]  Test 05 - Main Menu Support >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch6
if %START% gtr 6 goto :batch%START%
echo.
echo [6/17] Running: Test 06 - Login Premium User...
call maestro test "%PROJECT_DIR%\batch_06_test_06.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [06/17]  Test 06 - Login Premium User >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [06/17]  Test 06 - Login Premium User >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch7
if %START% gtr 7 goto :batch%START%
echo.
echo [7/17] Running: Test 07 - Login Basic User Storage Limit...
call maestro test "%PROJECT_DIR%\batch_07_test_07.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [07/17]  Test 07 - Login Basic User Storage Limit >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [07/17]  Test 07 - Login Basic User Storage Limit >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch8
if %START% gtr 8 goto :batch%START%
echo.
echo [8/17] Running: Test 08 - Login Basic User...
call maestro test "%PROJECT_DIR%\batch_08_test_08.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [08/17]  Test 08 - Login Basic User >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [08/17]  Test 08 - Login Basic User >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch9
if %START% gtr 9 goto :batch%START%
echo.
echo [9/17] Running: Test 09 - Permission Allow All...
call maestro test "%PROJECT_DIR%\batch_09_test_09.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [09/17]  Test 09 - Permission Allow All >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [09/17]  Test 09 - Permission Allow All >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch10
if %START% gtr 10 goto :batch%START%
echo.
echo [10/17] Running: Test 09a - Permission Select Photos Videos...
call maestro test "%PROJECT_DIR%\batch_10_test_09a.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [10/17]  Test 09a - Permission Select Photos Videos >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [10/17]  Test 09a - Permission Select Photos Videos >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch11
if %START% gtr 11 goto :batch%START%
echo.
echo [11/17] Running: Test 09b - Permission Dont Allow...
call maestro test "%PROJECT_DIR%\batch_11_test_09b.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [11/17]  Test 09b - Permission Dont Allow >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [11/17]  Test 09b - Permission Dont Allow >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch12
if %START% gtr 12 goto :batch%START%
echo.
echo [12/17] Running: Test 10 - Register New User Backup...
call maestro test "%PROJECT_DIR%\batch_12_test_10.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [12/17]  Test 10 - Register New User Backup >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [12/17]  Test 10 - Register New User Backup >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch13
if %START% gtr 13 goto :batch%START%
echo.
echo [13/17] Running: Test 12 - Remove Sentry Tracker...
call maestro test "%PROJECT_DIR%\batch_13_test_12.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [13/17]  Test 12 - Remove Sentry Tracker >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [13/17]  Test 12 - Remove Sentry Tracker >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch14
if %START% gtr 14 goto :batch%START%
echo.
echo [14/17] Running: Test 13 - Offline Error Handling...
call maestro test "%PROJECT_DIR%\batch_14_test_13.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [14/17]  Test 13 - Offline Error Handling >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [14/17]  Test 13 - Offline Error Handling >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch15
if %START% gtr 15 goto :batch%START%
echo.
echo [15/17] Running: Test 14a - Gallery View Top Menu...
call maestro test "%PROJECT_DIR%\batch_15_test_14a.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [15/17]  Test 14a - Gallery View Top Menu >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [15/17]  Test 14a - Gallery View Top Menu >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch16
if %START% gtr 16 goto :batch%START%
echo.
echo [16/17] Running: Test 14b - Gallery View Bottom Action Bar...
call maestro test "%PROJECT_DIR%\batch_16_test_14b.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [16/17]  Test 14b - Gallery View Bottom Action Bar >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [16/17]  Test 14b - Gallery View Bottom Action Bar >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:batch17
if %START% gtr 17 goto :batch%START%
echo.
echo [17/17] Running: Test 14c - Gallery View Bottom Action Bar Part 2...
call maestro test "%PROJECT_DIR%\batch_17_test_14c.yaml"
set R=!ERRORLEVEL!
if !R! neq 0 (
    echo   FAILED
    echo FAILED  [17/17]  Test 14c - Gallery View Bottom Action Bar Part 2 >> "%REPORT_FILE%"
    set /a FAIL_COUNT+=1
    adb shell pm clear %ACCOUNT_PACKAGE%
    call maestro test "%CLEANUP_FLOW%"
) else (
    echo   PASSED
    echo PASSED  [17/17]  Test 14c - Gallery View Bottom Action Bar Part 2 >> "%REPORT_FILE%"
    set /a PASS_COUNT+=1
)

:done
echo.
echo ==========================================
echo              FINAL REPORT
echo ==========================================
if exist "%REPORT_FILE%" (
    type "%REPORT_FILE%"
)
echo.
echo Total: 17  ^|  Passed: !PASS_COUNT!  ^|  Failed: !FAIL_COUNT!
echo ==========================================
pause
exit /b 0
