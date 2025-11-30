@echo off
chcp 65001 >nul

echo 🔪 프로세스 종료 중...

tasklist | find /i "main.exe" >nul 2>&1

if %errorlevel% equ 0 (
    taskkill /F /IM main.exe >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ 종료됨
    ) else (
        echo ❌ 종료 실패
    )
) else (
    echo ⚠️ 실행 중인 프로세스 없음
)

echo.
timeout /t 2 >nul
