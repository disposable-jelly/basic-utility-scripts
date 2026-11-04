@ECHO off
SET here=%~dp0
Powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%here%\get-macs.ps1"