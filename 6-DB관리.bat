@echo off
chcp 65001 >nul
title OCD - Prisma Studio
cd /d "%~dp0"

where node >nul 2>&1
if errorlevel 1 (
    echo Node.js가 설치되어 있지 않습니다.
    pause
    exit /b 1
)

call npm run db:studio
pause
