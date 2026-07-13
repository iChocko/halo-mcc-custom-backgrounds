@echo off
title Halo MCC - Restore / Restaurar
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\3-restaurar.ps1"
if errorlevel 1 pause
