@echo off
chcp 65001 >nul
title OCD - 개발 서버
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start-dev.ps1"

pause
