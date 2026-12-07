@echo off
title Copy project to C:\wsc and open in Android Studio
rem React Native's C++ build exceeds the Windows 260-character path limit in deep folders,
rem so build from a short path: C:\wsc
if not exist C:\wsc mkdir C:\wsc || (echo Could not create C:\wsc & pause & exit /b 1)
echo Copying project to C:\wsc ...
robocopy "%~dp0." C:\wsc /E /NFL /NDL /NJH /NJS /NP /XD .git .cxx .idea .expo "%~dp0android\.gradle" "%~dp0android\build" "%~dp0android\app\build" /XF *.log *.mp4 *.zip > nul
cd /d C:\wsc
if not exist node_modules (
  echo Installing packages, this takes a minute...
  call npm install > "%~dp0install.log" 2>&1 || (echo npm install failed, see install.log & pause & exit /b 1)
)
echo Opening C:\wsc\android in Android Studio...
start "" "C:\Program Files\Android\Android Studio\bin\studio64.exe" "C:\wsc\android"
