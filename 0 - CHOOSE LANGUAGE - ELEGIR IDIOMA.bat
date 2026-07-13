@echo off
title Halo MCC - Language / Idioma
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\0-idioma.ps1"
if errorlevel 1 pause
