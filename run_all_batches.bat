@echo off
setlocal

set PROJECT_DIR=C:\Automation\cloud_photos_automation_temp
set START=%1
if "%START%"=="" set START=1

echo ==========================================
echo Running Cloud Photos Maestro Test Batches (starting from %START%)
echo ==========================================

if %START% gtr 1 goto :batch%START%

:batch1
echo.
echo [1/18] Running batch_01_test_01 (Main Menu Element Display)...
call maestro test "%PROJECT_DIR%\batch_01_test_01.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch2
if %START% gtr 2 goto :batch%START%
echo.
echo [2/18] Running batch_02_test_02 (Main Menu Backup Security)...
call maestro test "%PROJECT_DIR%\batch_02_test_02.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch3
if %START% gtr 3 goto :batch%START%
echo.
echo [3/18] Running batch_03_test_03 (Main Menu General)...
call maestro test "%PROJECT_DIR%\batch_03_test_03.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch4
if %START% gtr 4 goto :batch%START%
echo.
echo [4/18] Running batch_04_test_04 (Main Menu Theme About)...
call maestro test "%PROJECT_DIR%\batch_04_test_04.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch5
if %START% gtr 5 goto :batch%START%
echo.
echo [5/18] Running batch_05_test_05 (Main Menu Support)...
call maestro test "%PROJECT_DIR%\batch_05_test_05.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch6
if %START% gtr 6 goto :batch%START%
echo.
echo [6/18] Running batch_06_test_06 (Login Premium User)...
call maestro test "%PROJECT_DIR%\batch_06_test_06.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch7
if %START% gtr 7 goto :batch%START%
echo.
echo [7/18] Running batch_07_test_07 (Login Basic User Storage Limit)...
call maestro test "%PROJECT_DIR%\batch_07_test_07.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch8
if %START% gtr 8 goto :batch%START%
echo.
echo [8/18] Running batch_08_test_08 (Login Basic User)...
call maestro test "%PROJECT_DIR%\batch_08_test_08.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch9
if %START% gtr 9 goto :batch%START%
echo.
echo [9/18] Running batch_09_test_09 (Permission Popup Allow All)...
call maestro test "%PROJECT_DIR%\batch_09_test_09.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch10
if %START% gtr 10 goto :batch%START%
echo.
echo [10/18] Running batch_10_test_09a (Permission Select Photos Videos)...
call maestro test "%PROJECT_DIR%\batch_10_test_09a.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch11
if %START% gtr 11 goto :batch%START%
echo.
echo [11/18] Running batch_11_test_09b (Permission Dont Allow)...
call maestro test "%PROJECT_DIR%\batch_11_test_09b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch12
if %START% gtr 12 goto :batch%START%
echo.
echo [12/18] Running batch_12_test_10 (Register New User Backup)...
call maestro test "%PROJECT_DIR%\batch_12_test_10.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch13
if %START% gtr 13 goto :batch%START%
echo.
echo [13/18] Running batch_13_test_12 (Remove Sentry Tracker)...
call maestro test "%PROJECT_DIR%\batch_13_test_12.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch14
if %START% gtr 14 goto :batch%START%
echo.
echo [14/18] Running batch_14_test_13 (Offline Error Handling)...
call maestro test "%PROJECT_DIR%\batch_14_test_13.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch15
if %START% gtr 15 goto :batch%START%
echo.
echo [15/18] Running batch_15_test_14a (Gallery View Top Menu)...
call maestro test "%PROJECT_DIR%\batch_15_test_14a.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch16
if %START% gtr 16 goto :batch%START%
echo.
echo [16/18] Running batch_16_test_14b (Gallery View Bottom Action Bar)...
call maestro test "%PROJECT_DIR%\batch_16_test_14b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch17
if %START% gtr 17 goto :batch%START%
echo.
echo [17/18] Running batch_17_test_14c (Gallery View Bottom Action Bar Part 2)...
call maestro test "%PROJECT_DIR%\batch_17_test_14c.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch18
if %START% gtr 18 goto :batch%START%
echo.
echo [18/18] Running batch_18_test_15 (Gallery Redirect User Not Connected)...
call maestro test "%PROJECT_DIR%\batch_18_test_15.yaml"
if %ERRORLEVEL% neq 0 goto :failed

echo.
echo ==========================================
echo ALL BATCHES PASSED!
echo ==========================================
pause
exit /b 0

:failed
echo.
echo ==========================================
echo TEST FAILED! Stopping execution.
echo ==========================================
pause
exit /b 1
