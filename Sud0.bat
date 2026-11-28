@echo off
title Sud0 Launcher
setlocal
cd /d "%~dp0"
if "%~1"=="" (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Sud0.ps1" -Mode gui
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Sud0.ps1" %*
)
if errorlevel 1 pause
