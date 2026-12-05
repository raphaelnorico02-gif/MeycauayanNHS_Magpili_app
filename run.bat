@echo off
 title SHS Portal - Local Web Server
 cd /d "%~dp0"
 where powershell.exe >nul 2>nul
 if errorlevel 1 (
   echo Windows PowerShell was not found.
   echo You can use VS Code Live Server as an alternative.
   pause
   exit /b 1
 )
 powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0run_server.ps1"
