@echo off
chcp 65001 >nul

echo 🔍 등록 상태 확인 중...
echo.

reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdate" >nul 2>&1

if %errorlevel% equ 0 (
    echo ✅ 등록되어 있음
    echo.
    reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdate"
) else (
    echo ❌ 등록되지 않음
)

echo.
pause