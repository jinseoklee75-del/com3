@echo off
chcp 65001 >nul
title OCD - 서비스 종료
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\stop.ps1"
echo.
pause
