@echo off
rem Starts the game in its own window (Microsoft Edge or Chrome), or in the default browser.
setlocal
cd /d "%~dp0"
if not exist "index.html" goto unzip
if not exist "three.min.js" goto unzip
set "PAGE=file:///%CD:\=/%/index.html"
set "KEY=SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths"
reg query "HKLM\%KEY%\msedge.exe" >nul 2>nul && goto edge
reg query "HKLM\%KEY%\chrome.exe" >nul 2>nul && goto chrome
reg query "HKCU\%KEY%\chrome.exe" >nul 2>nul && goto chrome
start "" "index.html"
goto end
:edge
start "" msedge.exe --app="%PAGE%" --start-maximized
goto end
:chrome
start "" chrome.exe --app="%PAGE%" --start-maximized
goto end
:unzip
echo.
echo  Please unzip the whole folder first:
echo  right click the ZIP file, then "Extract All...", then run this file again.
echo.
pause
:end
endlocal
