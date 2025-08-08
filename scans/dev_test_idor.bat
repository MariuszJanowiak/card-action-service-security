@echo off
setlocal
set BASE=https://localhost:5001
set KEY=super-secret-bank-key
set OUTDIR=..\evidence\http
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

set F1=%OUTDIR%\dev_idor_user2.txt
> "%F1%" echo === IDOR (DEV): Access other user's card (User2) ===
>> "%F1%" echo Timestamp: %TS%
curl.exe -k -i -H "X-API-KEY: %KEY%" "%BASE%/api/v1/Card?UserId=User2^&CardNumber=Card11" >> "%F1%"
>> "%F1%" echo Expected: should be denied if access control binds identity to resource

set F2=%OUTDIR%\dev_idor_user1.txt
> "%F2%" echo === IDOR CONTROL (DEV): Own user (User1) ===
>> "%F2%" echo Timestamp: %TS%
curl.exe -k -i -H "X-API-KEY: %KEY%" "%BASE%/api/v1/Card?UserId=User1^&CardNumber=Card11" >> "%F2%"
>> "%F2%" echo Expected: normal access for own resource

echo [INFO] IDOR (DEV) done: %F1%, %F2%
endlocal
