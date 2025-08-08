@echo off
setlocal
set BASE=https://localhost:5001
set KEY=super-secret-bank-key
set OUTDIR=..\evidence\http
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

set F=%OUTDIR%\dev_ratelimit_codes.txt
> "%F%" echo === RATE LIMIT (DEV) ===
>> "%F%" echo Timestamp: %TS%
>> "%F%" echo Note: DEV uses MonitorMode=true (no 429 expected)
for /L %%i in (1,1,15) do (
  curl.exe -k -s -o NUL -w "%%{http_code}\n" -H "X-API-KEY: %KEY%" ^
    "%BASE%/api/v1/Card?UserId=User1^&CardNumber=Card11"
) >> "%F%"

echo [INFO] Rate-limit (DEV) done: %F%
endlocal
