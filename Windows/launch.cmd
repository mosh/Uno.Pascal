@echo off
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0launch.ps1" %*
exit /b %errorlevel%
