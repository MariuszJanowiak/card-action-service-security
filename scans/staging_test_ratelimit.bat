@echo off
setlocal
set BASE=https://localhost:5201
set KEY=staging-bank-key
set OUTDIR=..\evidence\http
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

set F=%OUTDIR%\stg_ratelimit_codes.txt
> "%F%" echo === RATE LIMIT (STAGING) ===
>> "%F%" echo Timestamp: %TS%
>> "%F%" echo Expect 429 after ~10 req/min (Limit=10)
for /L %%i in (1,1,15) do (
  curl.exe -k -s -o NUL -w "%%{http_code}\n" -H "X-API-KEY: %KEY%" ^
    "%BASE%/api/v1/Card?UserId=UserDb1^&CardNumber=DbCard001"
) >> "%F%"

echo [INFO] Rate-limit (STAGING) done: %F%
endlocal
