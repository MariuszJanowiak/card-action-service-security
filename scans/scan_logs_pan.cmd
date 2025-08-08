@echo off
setlocal
set LOG=%APPDATA%\CardActionService\logs\service.log
set OUTDIR=..\evidence\logs
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

if not exist "%LOG%" (
  echo [ERROR] Log not found: %LOG%
  exit /b 1
)

set F=%OUTDIR%\pan_hits.txt
> "%F%" echo === LOG SCAN FOR PAN/PII ===
>> "%F%" echo Timestamp: %TS%
>> "%F%" echo File: %LOG%
>> "%F%" echo First 20 lines:
powershell -NoProfile -Command "Get-Content -Path '%LOG%' -TotalCount 20" >> "%F%"
>> "%F%" echo.
>> "%F%" echo Sequences of 12+ digits (possible PAN):
findstr /R "[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]" "%LOG%" >> "%F%"

echo [INFO] Log scan done: %F%
endlocal
