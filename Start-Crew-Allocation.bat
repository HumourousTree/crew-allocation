@echo off
setlocal
title Crew Allocation - checking for updates
rem Downloads the newest version of the app, then opens it. If there is no internet it opens the last saved copy.
set "URL=https://raw.githubusercontent.com/HumourousTree/crew-allocation/main/index.html"
set "DIR=%LOCALAPPDATA%\CrewAllocation"
set "FILE=%DIR%\index.html"
if not exist "%DIR%" mkdir "%DIR%"
echo Checking for updates...
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { Invoke-WebRequest -UseBasicParsing -TimeoutSec 20 -Uri '%URL%' -OutFile '%FILE%.new'; if ((Get-Item '%FILE%.new').Length -gt 50000) { Move-Item -Force '%FILE%.new' '%FILE%'; Write-Host 'Up to date.' } else { Remove-Item '%FILE%.new'; Write-Host 'Update looked wrong. Using the saved copy.' } } catch { Write-Host 'Could not reach the internet. Using the saved copy.' }"
if not exist "%FILE%" (
  echo.
  echo No saved copy yet and no internet. Connect to the internet and run this again.
  pause
  exit /b 1
)
start "" "%FILE%"
exit /b 0
