@echo off
chcp 65001 >nul
title OCD - 프로덕션 배포
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start-prod.ps1"
echo.
pause
