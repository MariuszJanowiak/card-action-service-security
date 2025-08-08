@echo off
setlocal
set BASE=https://localhost:5001/api/v1/Card
set KEY=super-secret-bank-key
set OUTDIR=..\evidence\http
if not exist "%OUTDIR%" mkdir "%OUTDIR%"
set TS=%date% %time%

:: No API key
set F1=%OUTDIR%\dev_no_key.txt
> "%F1%" echo === AUTH (DEV): No API key ===
>> "%F1%" echo Timestamp: %TS%
curl.exe -k -i -G "%BASE%" --data-urlencode "UserId=User1" --data-urlencode "CardNumber=Card11" >> "%F1%"
>> "%F1%" echo Expected: 401 Unauthorized (ApiKey middleware)

:: Wrong API key
set F2=%OUTDIR%\dev_wrong_key.txt
> "%F2%" echo === AUTH (DEV): Wrong API key ===
>> "%F2%" echo Timestamp: %TS%
curl.exe -k -i -G "%BASE%" --header "X-API-KEY:wrong" --data-urlencode "UserId=User1" --data-urlencode "CardNumber=Card11" >> "%F2%"
>> "%F2%" echo Expected: 401 Unauthorized

:: Correct API key
set F3=%OUTDIR%\dev_good_key.txt
> "%F3%" echo === AUTH (DEV): Correct API key ===
>> "%F3%" echo Timestamp: %TS%
curl.exe -k -i -G "%BASE%" --header "X-API-KEY:%KEY%" --data-urlencode "UserId=User1" --data-urlencode "CardNumber=Card11" >> "%F3%"
>> "%F3%" echo Expected: 200/404/400 depending on data

echo [INFO] Auth (DEV) done: %F1%, %F2%, %F3%
endlocal
