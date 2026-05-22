@echo off
chcp 65001 >nul
title OCD - HTML 문서 포털
cd /d "%~dp0"

start "" "%~dp0html\index.html"
echo HTML 문서 포털을 브라우저에서 엽니다.
timeout /t 2 >nul
