@echo off
chcp 65001 >nul
title OCD - 최초 설치
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\setup.ps1"
echo.
pause
