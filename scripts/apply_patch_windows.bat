@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ============================================================
echo   《光明力量 III 特典盘》简体中文汉化版 v1.0.0 一键打补丁
echo ============================================================
echo.

set "PATCH=sf3_premium_disc_cn_v1.0.0_track1.xdelta"
set "ORIG_T1=Shining Force III Premium Disc (Japan) (Track 1).bin"
set "ORIG_T2=Shining Force III Premium Disc (Japan) (Track 2).bin"
set "OUT_DIR=output_sf3_premium_cn_v1.0.0"
set "OUT_T1=%OUT_DIR%\光明力量3 特典盘 (汉化版 v1.0.0) (Track 1).bin"
set "OUT_T2=%OUT_DIR%\光明力量3 特典盘 (汉化版 v1.0.0) (Track 2).bin"
set "OUT_CUE=%OUT_DIR%\光明力量3 特典盘 (汉化版 v1.0.0).cue"

if not exist "%PATCH%" (
    echo [错误] 找不到补丁文件 %PATCH%
    echo 请先从 GitHub Releases 下载完整补丁包 SF3_Premium_Disc_CN_v1.0.0_Patch.zip 并解压。
    pause
    exit /b 1
)

set "XDELTA="
if exist ".\xdelta3.exe" (
    set "XDELTA=.\xdelta3.exe"
) else if exist ".\xdelta3-3.1.0-x86_64.exe" (
    set "XDELTA=.\xdelta3-3.1.0-x86_64.exe"
) else (
    where xdelta3 >nul 2>&1
    if not errorlevel 1 set "XDELTA=xdelta3"
)

if "%XDELTA%"=="" (
    echo [提示] 未检测到 xdelta3.exe。
    echo 1. 请从本仓库 Releases 重新下载已内置 xdelta3.exe 的 SF3_Premium_Disc_CN_v1.0.0_Patch.zip；
    echo 2. 或手动下载官方 xdelta3 v3.1.0（https://github.com/jmacd/xdelta-gpl/releases/tag/v3.1.0）
    echo    重命名为 xdelta3.exe 放到本目录后重新双击运行；
    echo 3. 也可直接使用图形界面工具 Delta Patcher 打补丁。
    pause
    exit /b 1
)

if not exist "%ORIG_T1%" (
    for %%F in (*.bin) do (
        if "%%~zF"=="555869328" set "ORIG_T1=%%F"
    )
)
if not exist "%ORIG_T2%" (
    for %%F in (*.bin) do (
        if "%%~zF"=="1818096" set "ORIG_T2=%%F"
    )
)

if not exist "%ORIG_T1%" (
    echo [错误] 当前目录未找到 Redump 标准日文原盘 Track 1（需精确为 555,869,328 字节）：
    echo        Shining Force III Premium Disc (Japan) (Track 1).bin
    echo 请把日文原盘 Track 1 和 Track 2 两个 .bin 文件放到本文件夹后重新双击运行。
    pause
    exit /b 1
)

echo [信息] 使用补丁工具：%XDELTA%
echo [信息] 检测到原盘 Track 1：%ORIG_T1%
if exist "%ORIG_T2%" echo [信息] 检测到原盘 Track 2：%ORIG_T2%
echo.

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

echo [1/3] 正在应用 xdelta3 补丁，请稍候几秒...
"%XDELTA%" -f -d -s "%ORIG_T1%" "%PATCH%" "%OUT_T1%"
if errorlevel 1 (
    echo [失败] 打补丁失败，请核对原盘 Track 1 是否为 Redump 标准镜像（SHA-256: f024e086...）。
    pause
    exit /b 1
)

if exist "%ORIG_T2%" (
    echo [2/3] 正在复制原盘 Track 2...
    copy /y "%ORIG_T2%" "%OUT_T2%" >nul
) else (
    echo [警告] 未找到原盘 Track 2（1,818,096 字节），请手动复制到 %OUT_T2%
)

echo [3/3] 正在生成 .cue 文件并校验 SHA-256...
copy /y "光明力量3 特典盘 (汉化版 v1.0.0).cue" "%OUT_CUE%" >nul 2>&1
if not exist "%OUT_CUE%" (
    (
        echo CATALOG 0000000000000
        echo FILE "光明力量3 特典盘 (汉化版 v1.0.0) (Track 1).bin" BINARY
        echo   TRACK 01 MODE1/2352
        echo     INDEX 01 00:00:00
        echo FILE "光明力量3 特典盘 (汉化版 v1.0.0) (Track 2).bin" BINARY
        echo   TRACK 02 AUDIO
        echo     INDEX 00 00:00:00
        echo     INDEX 01 00:02:00
    ) > "%OUT_CUE%"
)

certutil -hashfile "%OUT_T1%" SHA256
echo.
echo 期望 SHA-256: dd2497fe97721108c8a925becb75e03d892e4ab8839ee22597c61401fa112749
echo 若上方校验码一致，用模拟器加载 %OUT_CUE% 即可开玩！
pause
