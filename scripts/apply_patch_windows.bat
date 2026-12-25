@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "%~dp0apply_patch_windows.ps1" goto :missing_ps1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply_patch_windows.ps1"
set "RC=%ERRORLEVEL%"
echo.
pause
exit /b %RC%

:missing_ps1
echo [ERROR] Cannot find apply_patch_windows.ps1 in the current folder.
echo Please extract ALL files from SF3_Premium_Disc_CN_v1.0.0_Patch.zip into the same folder.
echo.
pause
exit /b 1
