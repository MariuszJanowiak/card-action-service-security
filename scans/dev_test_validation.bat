@echo off
setlocal
set BASE=https://localhost:5001
set KEY=super-secret-bank-key
set OUTDIR=..\evidence\http
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

set F=%OUTDIR%\dev_validation_nondigits.txt
> "%F%" echo === VALIDATION (DEV): Non-digits in CardNumber ===
>> "%F%" echo Timestamp: %TS%
curl.exe -k -i -H "X-API-KEY: %KEY%" "%BASE%/api/v1/Card?UserId=User1^&CardNumber=ABCDE123" >> "%F%"
>> "%F%" echo Expected (DEV): may pass model binding (DEV only requires NotEmpty)

echo [INFO] Validation (DEV) done: %F%
endlocal
