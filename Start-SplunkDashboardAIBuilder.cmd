@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Start-SplunkDashboardAIBuilder.ps1"
if errorlevel 1 pause
