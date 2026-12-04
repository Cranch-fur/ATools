@echo off
cd /d "%~dp0"
title ATools
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ATools.ps1"
