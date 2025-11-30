echo off

REM main.exe 찾기
set EXE_PATH=%~dp0main.exe
if not exist "%EXE_PATH%" set EXE_PATH=%~dp0dist\main\main.exe

if not exist "%EXE_PATH%" (
    echo ❌ main.exe 없음
    timeout /t 2 >nul
    exit /b 1
)

echo 🚀 실행 중...
start "" "%EXE_PATH%"
echo ✅ 백그라운드로 실행됨
timeout /t 2 >nul
