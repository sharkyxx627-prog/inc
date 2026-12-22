@echo off
REM Run ONCE - makes "inc" work in Win+R
setlocal EnableDelayedExpansion
set "SRC=%~dp0"
set "DEST=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\INC"
mkdir "%DEST%" 2>nul
copy /Y "%SRC%inc.cmd" "%DEST%\inc.cmd" >nul
powershell -NoProfile -Command "$p=[Environment]::GetEnvironmentVariable('Path','User'); if($p -notlike '*%DEST%*'){[Environment]::SetEnvironmentVariable('Path', $p + ';%DEST%', 'User')}"
echo.
echo [INC] Installed. Now press Win+R and type: inc
pause
