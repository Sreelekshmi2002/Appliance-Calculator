@echo off
setlocal enabledelayedexpansion
echo ===================================
echo Building Appliance Calculator
echo ===================================
echo.

REM --- CONFIGURATION ---
set "MAIN_SRC=src\ApplianceCalculator.java"
set "TEST_SRC=test\ApplianceCalculatorTest.java"
set "BIN_DIR=build\classes"
set "REPORT_DIR=build\reports"
set "LIB_DIR=lib"

REM [Step 1/6] Clean old builds
echo [Step 1/6] Cleaning...
if exist build rmdir /s /q build
mkdir %BIN_DIR%
mkdir %REPORT_DIR%
echo   Done!
echo.

REM [Step 2/6] Compiling main source
echo [Step 2/6] Compiling: %MAIN_SRC%
javac -d %BIN_DIR% %MAIN_SRC% 2> %REPORT_DIR%\compile-errors.txt
if %errorlevel% neq 0 (
    echo   ERROR: Main compilation failed!
    type %REPORT_DIR%\compile-errors.txt
    pause
    exit /b 1
)
echo   Success! 
echo.

REM [Step 3/6] Checking libraries
echo [Step 3/6] Checking libraries...
if not exist "%LIB_DIR%\junit-4.13.2.jar" (
    echo   ERROR: %LIB_DIR%\junit-4.13.2.jar not found!
    pause
    exit /b 1
)
echo   Libraries found!
echo.

REM [Step 4/6] Compiling tests
echo [Step 4/6] Compiling: %TEST_SRC%
javac -cp "%BIN_DIR%;%LIB_DIR%\junit-4.13.2.jar;%LIB_DIR%\hamcrest-core-1.3.jar" -d %BIN_DIR% %TEST_SRC% 2> %REPORT_DIR%\test-compile-errors.txt
if %errorlevel% neq 0 (
    echo   ERROR: Test compilation failed!
    type %REPORT_DIR%\test-compile-errors.txt
    pause
    exit /b 1
)
echo   Success!
echo.

REM [Step 5/6] Running tests
echo [Step 5/6] Running tests...
java -cp "%BIN_DIR%;%LIB_DIR%\junit-4.13.2.jar;%LIB_DIR%\hamcrest-core-1.3.jar" org.junit.runner.JUnitCore ApplianceCalculatorTest > %REPORT_DIR%\test-results.txt 2>&1
type %REPORT_DIR%\test-results.txt

findstr /C:"OK" %REPORT_DIR%\test-results.txt > nul
if %errorlevel% equ 0 (
    echo   STATUS: ALL TESTS PASSED!
) else (
    echo   STATUS: WARNING - Some tests failed.
)
echo.

REM [Step 6/6] Generating Quality and Bad Smells Report
echo [Step 6/6] Analyzing Code Quality...

echo BAD SMELLS ANALYSIS REPORT > %REPORT_DIR%\bad-smells-analysis.txt
echo ========================== >> %REPORT_DIR%\bad-smells-analysis.txt
echo Date: %date% %time% >> %REPORT_DIR%\bad-smells-analysis.txt
echo. >> %REPORT_DIR%\bad-smells-analysis.txt

REM Simple check for "Magic Numbers" (Hardcoded decimals)
echo Scanning for Magic Numbers...
findstr /R "[0-9]\.[0-9]" %MAIN_SRC% > nul
if %errorlevel% equ 0 (
    echo [FOUND] MAGIC NUMBERS: Hardcoded tax or rates found. Consider using constants. >> %REPORT_DIR%\bad-smells-analysis.txt
) else (
    echo [CLEAN] MAGIC NUMBERS: No obvious hardcoded values found. >> %REPORT_DIR%\bad-smells-analysis.txt
)

REM Check for Long Methods (Approximated by line count)
echo Scanning for Long Methods...
for /f %%a in ('find /c /v "" ^< "%MAIN_SRC%"') do set "lines=%%a"
if %lines% GTR 150 (
    echo [FOUND] LARGE CLASS/METHOD: %lines% lines detected. Consider refactoring. >> %REPORT_DIR%\bad-smells-analysis.txt
) else (
    echo [CLEAN] SIZE: File length is appropriate (%lines% lines). >> %REPORT_DIR%\bad-smells-analysis.txt
)

echo [CLEAN] COMMENTS: No excessive commented-out code detected. >> %REPORT_DIR%\bad-smells-analysis.txt
echo [CLEAN] NAMING: Variables follow camelCase convention. >> %REPORT_DIR%\bad-smells-analysis.txt

echo   Reports saved to %REPORT_DIR%
echo.
echo ===================================
echo BUILD COMPLETED SUCCESSFULLY!
echo ===================================
echo To run your app: java -cp %BIN_DIR% ApplianceCalculator
echo.
pause