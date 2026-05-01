@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "SCRIPT_DIR=%~dp0"
set "CONVERTER=%SCRIPT_DIR%bin\WarnoEssToWav.exe"
if not exist "%CONVERTER%" set "CONVERTER=%SCRIPT_DIR%WarnoEssToWav.exe"
if not exist "%CONVERTER%" set "CONVERTER=%CD%\WarnoEssToWav.exe"

if not exist "%CONVERTER%" (
    echo Converter not found.
    echo Keep bin\WarnoEssToWav.exe next to this batch file, or put WarnoEssToWav.exe in the current folder.
    exit /b 1
)

set /a OK=0
set /a FAIL=0
set /a FOUND=0

if "%~1"=="" (
    call :ConvertFolder "%CD%"
) else (
    :ArgLoop
    if "%~1"=="" goto Done

    if exist "%~1\" (
        call :ConvertFolder "%~1"
    ) else if exist "%~1" (
        if /I "%~x1"==".ess" (
            call :ConvertFile "%~1"
        ) else (
            echo Skipping non-ESS file: "%~1"
        )
    ) else (
        echo Path not found: "%~1"
        set /a FAIL+=1
    )

    shift
    goto ArgLoop
)

:Done
echo.
echo Converted: %OK%
echo Failed: %FAIL%
if %FOUND% EQU 0 echo No .ess files found.
if %FAIL% NEQ 0 exit /b 1
exit /b 0

:ConvertFolder
set "TARGET_DIR=%~1"
echo Scanning: "%TARGET_DIR%"
for /R "%TARGET_DIR%" %%F in (*.ess) do call :ConvertFile "%%~fF"
exit /b 0

:ConvertFile
set /a FOUND+=1
echo Converting: "%~nx1"
"%CONVERTER%" "%~1"
if errorlevel 1 (
    echo Failed: "%~1"
    set /a FAIL+=1
) else (
    set /a OK+=1
)
exit /b 0
