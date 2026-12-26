@echo off
setlocal EnableExtensions

title EFS Vault Automation - Epitome Clinic

REM ============================================================
REM EFS VAULT AUTOMATION
REM Logging and Security Verification Reporting
REM ============================================================

set "VAULT=%USERPROFILE%\Desktop\SecureVault"
set "LOGDIR=%USERPROFILE%\Desktop\SecureVault_Logs"
set "REPORTDIR=%USERPROFILE%\Desktop\SecureVault_Reports"

if not exist "%VAULT%" mkdir "%VAULT%"
if not exist "%LOGDIR%" mkdir "%LOGDIR%"
if not exist "%REPORTDIR%" mkdir "%REPORTDIR%"

for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "STAMP=%%i"

set "LOGFILE=%LOGDIR%\EFS_Log_%STAMP%.txt"
set "REPORT=%REPORTDIR%\EFS_Report_%STAMP%.txt"
set "VERIFY=%TEMP%\EFS_Verification_%STAMP%.txt"

call :LOG "============================================================"
call :LOG "EFS VAULT AUTOMATION - EXECUTION LOG"
call :LOG "============================================================"
call :LOG "Computer: %COMPUTERNAME%"
call :LOG "User: %USERNAME%"
call :LOG "Date: %DATE%"
call :LOG "Time: %TIME%"
call :LOG "Vault: %VAULT%"
call :LOG ""

REM STEP 1: CHECK VAULT

if not exist "%VAULT%" (
call :LOG "ERROR: Vault directory unavailable."
goto FAILED
)

call :LOG "SUCCESS: Vault directory available."

REM STEP 2: ENABLE EFS

call :LOG "Enabling EFS encryption..."

cipher /e /s:"%VAULT%" >> "%LOGFILE%" 2>&1

if errorlevel 1 (
call :LOG "ERROR: EFS command reported failure."
goto FAILED
)

call :LOG "EFS encryption command completed."

REM STEP 3: CHECK TEST FILE

if not exist "%VAULT%\Test.txt" (
call :LOG "ERROR: Test.txt not found."
goto FAILED
)

REM STEP 4: VERIFY ENCRYPTION

cipher /c "%VAULT%\Test.txt" > "%VERIFY%" 2>&1

findstr /b /c:"E Test.txt" "%VERIFY%" >nul

if errorlevel 1 (
call :LOG "ERROR: File encryption not confirmed."
type "%VERIFY%" >> "%LOGFILE%"
goto FAILED
)

type "%VERIFY%" >> "%LOGFILE%"

call :LOG "SUCCESS: Test file encryption confirmed."

REM STEP 5: EXTRACT SECURITY DETAILS

set "EFS_CERT=Not detected"
set "RECOVERY_CERT=Not detected"
set "ALGORITHM=Not detected"
set "KEY_LENGTH=Not detected"

for /f "tokens=*" %%A in ('findstr /c:"Certificate thumbprint:" "%VERIFY%"') do (
if "!EFS_CERT!"=="Not detected" (
set "EFS_CERT=%%A"
) else (
set "RECOVERY_CERT=%%A"
)
)

for /f "tokens=2 delims=:" %%A in ('findstr /c:"Algorithm:" "%VERIFY%"') do set "ALGORITHM=%%A"
for /f "tokens=2 delims=:" %%A in ('findstr /c:"Key Length:" "%VERIFY%"') do set "KEY_LENGTH=%%A"

REM STEP 6: GENERATE SUMMARY REPORT

(
echo ============================================================
echo EFS SECURITY VERIFICATION REPORT
echo ============================================================
echo.
echo Project: Epitome Clinic
echo Computer: %COMPUTERNAME%
echo User: %USERNAME%
echo Date: %DATE%
echo Time: %TIME%
echo.
echo ---------------- VAULT DETAILS ----------------
echo Vault Location: %VAULT%
echo Test File: Test.txt
echo.
echo ---------------- ENCRYPTION -------------------
echo Encryption Status: VERIFIED
echo Algorithm: %ALGORITHM%
echo Key Length:%KEY_LENGTH% bits
echo.
echo ---------------- CERTIFICATES ----------------
echo EFS Certificate: %EFS_CERT%
echo Recovery Certificate: %RECOVERY_CERT%
echo.
echo ---------------- FINAL RESULT -----------------
echo Overall Status: SUCCESSFUL
echo Recovery Test: NOT PERFORMED
echo.
echo Detailed Log: %LOGFILE%
echo ============================================================
) > "%REPORT%"

call :LOG "Summary report generated: %REPORT%"
call :LOG "OVERALL STATUS: SUCCESSFUL"

echo.
echo ============================================================
echo EFS AUTOMATION COMPLETED SUCCESSFULLY
echo ============================================================
echo Log: %LOGFILE%
echo Report: %REPORT%
echo.
pause
exit /b 0

:FAILED

call :LOG "OVERALL STATUS: FAILED"

echo.
echo EFS AUTOMATION FAILED.
echo Check the detailed log: %LOGFILE%
echo.
pause
exit /b 1

:LOG
setlocal DisableDelayedExpansion
echo [%DATE% %TIME%] %~1
echo [%DATE% %TIME%] %~1>> "%LOGFILE%"
endlocal
exit /b
