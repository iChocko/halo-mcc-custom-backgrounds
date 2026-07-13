@echo off
title Halo MCC - Step 2 / Paso 2
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\2-convertir-reemplazar.ps1"
if errorlevel 1 pause
