@echo off
setlocal
title YouTube - Salvesta video
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -File "%~dp0Salvesta-video.ps1"
if errorlevel 1 pause
endlocal
