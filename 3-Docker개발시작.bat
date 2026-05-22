@echo off
chcp 65001 >nul
title OCD - Docker 개발
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start-docker.ps1"
echo.
pause
