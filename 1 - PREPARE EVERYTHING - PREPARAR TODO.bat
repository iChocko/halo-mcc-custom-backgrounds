@echo off
title Halo MCC - Step 1 / Paso 1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\1-preparar.ps1"
if errorlevel 1 pause
