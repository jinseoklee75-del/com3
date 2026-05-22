@echo off
chcp 65001 >nul
title 조직역량개발비 관리 시스템
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\menu.ps1"

if errorlevel 1 (
    echo.
    echo 오류가 발생했습니다.
    pause
)
