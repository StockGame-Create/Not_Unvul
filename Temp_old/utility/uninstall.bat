@echo off
chcp 65001 >nul

echo 🗑️ 레지스트리 제거 중...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdate" /f >nul 2>&1

if %errorlevel% equ 0 (
    echo ✅ 제거 완료!
    echo.
    echo 자동 실행이 해제되었습니다.
) else (
    echo ⚠️ 등록되지 않았거나 이미 제거됨
)

echo.
timeout /t 3 >nul