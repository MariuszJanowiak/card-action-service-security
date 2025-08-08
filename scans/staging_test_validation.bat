@echo off
setlocal
set BASE=https://localhost:5201
set KEY=staging-bank-key
set OUTDIR=..\evidence\http
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

set F1=%OUTDIR%\stg_luhn_ok.txt
> "%F1%" echo === VALIDATION (STAGING): Valid Luhn ===
>> "%F1%" echo Timestamp: %TS%
curl.exe -k -i -H "X-API-KEY: %KEY%" "%BASE%/api/v1/Card?UserId=UserDb1^&CardNumber=4532015112830366" >> "%F1%"
>> "%F1%" echo Expected: 200 or 404 (passes validation)

set F2=%OUTDIR%\stg_luhn_bad.txt
> "%F2%" echo === VALIDATION (STAGING): Invalid Luhn ===
>> "%F2%" echo Timestamp: %TS%
curl.exe -k -i -H "X-API-KEY: %KEY%" "%BASE%/api/v1/Card?UserId=UserDb1^&CardNumber=4532015112830367" >> "%F2%"
>> "%F2%" echo Expected: 400 Bad Request (digits+length+Luhn enforced)

set F3=%OUTDIR%\stg_validation_nondigits.txt
> "%F3%" echo === VALIDATION (STAGING): Non-digits ===
>> "%F3%" echo Timestamp: %TS%
curl.exe -k -i -H "X-API-KEY: %KEY%" "%BASE%/api/v1/Card?UserId=UserDb1^&CardNumber=ABCDE123" >> "%F3%"
>> "%F3%" echo Expected: 400 Bad Request (digits-only regex)

echo [INFO] Validation (STAGING) done: %F1%, %F2%, %F3%
endlocal
