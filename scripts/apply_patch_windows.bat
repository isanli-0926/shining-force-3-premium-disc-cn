@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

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
    echo 请先从 GitHub Releases 下载补丁包并解压到当前文件夹。
    pause
    exit /b 1
)

where xdelta3 >nul 2>&1
if errorlevel 1 (
    if not exist "xdelta3.exe" (
        echo [提示] 未检测到 xdelta3.exe。
        echo 推荐 Windows 用户直接使用图形界面工具 Delta Patcher 打补丁，
        echo 或将 xdelta3.exe 放到本目录后重新双击运行本脚本。
        pause
        exit /b 1
    )
    set "XDELTA=.\xdelta3.exe"
) else (
    set "XDELTA=xdelta3"
)

if not exist "%ORIG_T1%" (
    echo [错误] 请将 Redump 日文原盘放在当前目录：
    echo        %ORIG_T1%
    echo        %ORIG_T2%
    pause
    exit /b 1
)

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

echo [1/3] 正在应用 xdelta3 补丁...
"%XDELTA%" -f -d -s "%ORIG_T1%" "%PATCH%" "%OUT_T1%"
if errorlevel 1 (
    echo [失败] 打补丁失败，请核对原盘 Track 1 是否为 Redump 标准镜像。
    pause
    exit /b 1
)

if exist "%ORIG_T2%" (
    echo [2/3] 正在复制原盘 Track 2...
    copy /y "%ORIG_T2%" "%OUT_T2%" >nul
) else (
    echo [警告] 未找到原盘 Track 2，请手动复制到 %OUT_T2%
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
