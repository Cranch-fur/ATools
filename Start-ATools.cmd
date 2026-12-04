@echo off
cd /d "%~dp0"
if not exist "%SystemRoot%\System32\conhost.exe" goto direct
start "ATools" "%SystemRoot%\System32\conhost.exe" powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ATools.ps1"
exit /b
:direct
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ATools.ps1"
