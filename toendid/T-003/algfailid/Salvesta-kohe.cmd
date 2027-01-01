@echo off
setlocal
title YouTube - Salvesta kohe
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -File "%~dp0Salvesta-kohe.ps1"
if errorlevel 1 pause
endlocal
