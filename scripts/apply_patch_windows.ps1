$ErrorActionPreference = "Stop"
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$WorkDir = $PSScriptRoot
Set-Location -LiteralPath $WorkDir

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  《光明力量 III 特典盘》简体中文汉化版 v1.0.0 一键打补丁" -ForegroundColor Yellow
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

$ExpectedOrigT1Sha = "f024e086293812f0dfa0b46626a9235ef0d54397d1b4a42d2f56036833da358a"
$ExpectedOutT1Sha  = "dd2497fe97721108c8a925becb75e03d892e4ab8839ee22597c61401fa112749"
$RedumpT1Size      = 555869328
$RedumpT2Size      = 1818096

$PatchFile = Join-Path $WorkDir "sf3_premium_disc_cn_v1.0.0_track1.xdelta"
$OutDir    = Join-Path $WorkDir "output_sf3_premium_cn_v1.0.0"
$TmpT1     = Join-Path $OutDir  "tmp_track1_patched.bin"
$OutT1Name  = "Shining Force III Premium Disc (CN v1.0.0) (Track 1).bin"
$OutT2Name  = "Shining Force III Premium Disc (CN v1.0.0) (Track 2).bin"
$OutCueName = "Shining Force III Premium Disc (CN v1.0.0).cue"
$OutT1     = Join-Path $OutDir $OutT1Name
$OutT2     = Join-Path $OutDir $OutT2Name
$OutCue    = Join-Path $OutDir $OutCueName

try {
    if (-not (Test-Path -LiteralPath $PatchFile)) {
        Write-Host "[错误] 当前文件夹找不到补丁文件：sf3_premium_disc_cn_v1.0.0_track1.xdelta" -ForegroundColor Red
        Write-Host "请把 SF3_Premium_Disc_CN_v1.0.0_Patch.zip 内的全部文件解压到同一个文件夹后再运行。"
        exit 1
    }

    # 1. Locate xdelta3.exe
    $Xdelta = $null
    foreach ($cand in @("xdelta3.exe", "xdelta3-3.1.0-x86_64.exe")) {
        $p = Join-Path $WorkDir $cand
        if (Test-Path -LiteralPath $p) {
            $Xdelta = $p
            break
        }
    }
    if (-not $Xdelta) {
        $cmd = Get-Command xdelta3 -ErrorAction SilentlyContinue
        if ($cmd) { $Xdelta = $cmd.Source }
    }
    if (-not $Xdelta) {
        Write-Host "[错误] 未找到 xdelta3.exe。" -ForegroundColor Red
        Write-Host "请从 Releases 重新下载最新版 SF3_Premium_Disc_CN_v1.0.0_Patch.zip（已内置 xdelta3.exe）。"
        exit 1
    }

    # 2. Locate Redump Track 1 & Track 2 (by default name or exact byte size)
    $DefaultT1 = Join-Path $WorkDir "Shining Force III Premium Disc (Japan) (Track 1).bin"
    $DefaultT2 = Join-Path $WorkDir "Shining Force III Premium Disc (Japan) (Track 2).bin"
    $OrigT1 = $null
    $OrigT2 = $null

    if (Test-Path -LiteralPath $DefaultT1) {
        $OrigT1 = $DefaultT1
    } else {
        $match1 = Get-ChildItem -LiteralPath $WorkDir -Filter "*.bin" -File | Where-Object { $_.Length -eq $RedumpT1Size } | Select-Object -First 1
        if ($match1) { $OrigT1 = $match1.FullName }
    }

    if (Test-Path -LiteralPath $DefaultT2) {
        $OrigT2 = $DefaultT2
    } else {
        $match2 = Get-ChildItem -LiteralPath $WorkDir -Filter "*.bin" -File | Where-Object { $_.Length -eq $RedumpT2Size } | Select-Object -First 1
        if ($match2) { $OrigT2 = $match2.FullName }
    }

    if (-not $OrigT1) {
        Write-Host "[错误] 未在当前文件夹检测到 Redump 标准日文原盘 Track 1（需精确为 555,869,328 字节）。" -ForegroundColor Red
        Write-Host ""
        Write-Host "当前文件夹里发现的镜像类文件如下：" -ForegroundColor Yellow
        $found = Get-ChildItem -LiteralPath $WorkDir -File | Where-Object { $_.Extension -match '^\.(bin|iso|chd|img|cue|mdf)$' }
        if ($found) {
            foreach ($f in $found) {
                Write-Host ("  - {0}  ({1:N0} 字节)" -f $f.Name, $f.Length)
            }
        } else {
            Write-Host "  (未发现任何 .bin / .iso / .chd 文件)"
        }
        Write-Host ""
        Write-Host "提示：请确认使用的是 Redump 标准双轨 BIN/CUE 日文原盘（Track 1 = 555,869,328 字节，Track 2 = 1,818,096 字节）。" -ForegroundColor Cyan
        Write-Host "如果手头是 .chd 或单轨镜像，请先转换为 Redump 标准双轨镜像后再打补丁。"
        exit 1
    }

    Write-Host "[信息] 补丁工具：$Xdelta" -ForegroundColor Gray
    Write-Host "[信息] 已识别原盘 Track 1：$(Split-Path -Leaf $OrigT1)" -ForegroundColor Green
    if ($OrigT2) {
        Write-Host "[信息] 已识别原盘 Track 2：$(Split-Path -Leaf $OrigT2)" -ForegroundColor Green
    } else {
        Write-Host "[警告] 未找到原盘 Track 2（1,818,096 字节），稍后需手动复制。" -ForegroundColor Yellow
    }
    Write-Host ""

    # 3. Verify original Track 1 SHA-256
    Write-Host "[1/4] 正在校验日文原盘 Track 1 的 SHA-256（约需 2~5 秒）..." -ForegroundColor Cyan
    $origSha = (Get-FileHash -LiteralPath $OrigT1 -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($origSha -ne $ExpectedOrigT1Sha) {
        Write-Host "[错误] 日文原盘 Track 1 校验码不匹配！" -ForegroundColor Red
        Write-Host "  实际 SHA-256：$origSha"
        Write-Host "  期望 SHA-256：$ExpectedOrigT1Sha"
        Write-Host "说明你的 Track 1 不是 Redump 标准日文原盘（Redump ID 6106979），无法直接应用本差分补丁。" -ForegroundColor Yellow
        exit 1
    }
    Write-Host "      原盘校验通过！" -ForegroundColor Green

    # 4. Apply xdelta3 patch (write to pure-ASCII temp path first to avoid codepage issues)
    if (-not (Test-Path -LiteralPath $OutDir)) {
        New-Item -ItemType Directory -Path $OutDir | Out-Null
    }
    if (Test-Path -LiteralPath $TmpT1) { Remove-Item -LiteralPath $TmpT1 -Force }
    if (Test-Path -LiteralPath $OutT1) { Remove-Item -LiteralPath $OutT1 -Force }

    Write-Host "[2/4] 正在应用 xdelta3 汉化差分补丁..." -ForegroundColor Cyan
    $RelOrigT1 = ".\" + (Split-Path -Leaf $OrigT1)
    $RelPatch  = ".\sf3_premium_disc_cn_v1.0.0_track1.xdelta"
    $RelTmpT1  = ".\output_sf3_premium_cn_v1.0.0\tmp_track1_patched.bin"

    $prevEAP = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    & $Xdelta -f -d -s $RelOrigT1 $RelPatch $RelTmpT1
    $xdExit = $LASTEXITCODE
    $ErrorActionPreference = $prevEAP

    if ($xdExit -ne 0 -or -not (Test-Path -LiteralPath $TmpT1)) {
        Write-Host "[失败] xdelta3 执行返回错误码 $xdExit。" -ForegroundColor Red
        Write-Host "如果原盘文件名包含特殊字符，可先将原盘重命名为 track1.bin 后重试，或使用 Delta Patcher 图形界面。" -ForegroundColor Yellow
        exit 1
    }
    Move-Item -LiteralPath $TmpT1 -Destination $OutT1 -Force

    # 5. Copy Track 2 and generate .cue
    Write-Host "[3/4] 正在复制 Track 2 并生成 .cue 引导文件..." -ForegroundColor Cyan
    if ($OrigT2) {
        Copy-Item -LiteralPath $OrigT2 -Destination $OutT2 -Force
    }

    $BundledCue = Join-Path $WorkDir $OutCueName
    if (Test-Path -LiteralPath $BundledCue) {
        Copy-Item -LiteralPath $BundledCue -Destination $OutCue -Force
    } else {
        $cueContent = @(
            'FILE "Shining Force III Premium Disc (CN v1.0.0) (Track 1).bin" BINARY'
            '  TRACK 01 MODE1/2352'
            '    INDEX 01 00:00:00'
            'FILE "Shining Force III Premium Disc (CN v1.0.0) (Track 2).bin" BINARY'
            '  TRACK 02 AUDIO'
            '    INDEX 00 00:00:00'
            '    INDEX 01 00:02:00'
        ) -join "`r`n"
        [System.IO.File]::WriteAllText($OutCue, $cueContent + "`r`n", [System.Text.Encoding]::ASCII)
    }

    # 6. Verify output Track 1 SHA-256
    Write-Host "[4/4] 正在校验生成的汉化版 Track 1..." -ForegroundColor Cyan
    $outSha = (Get-FileHash -LiteralPath $OutT1 -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($outSha -ne $ExpectedOutT1Sha) {
        Write-Host "[警告] 成品 SHA-256 不一致！" -ForegroundColor Red
        Write-Host "  实际：$outSha"
        Write-Host "  期望：$ExpectedOutT1Sha"
        exit 1
    }

    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host "  [成功] 《光明力量 III 特典盘》汉化版 v1.0.0 生成并校验通过！" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host "输出目录：$OutDir" -ForegroundColor White
    Write-Host "请用模拟器（SSF / Mednafen / RetroArch Beetle Saturn / Yaba Sanshiro）加载以下文件：" -ForegroundColor Cyan
    Write-Host "  $OutCue" -ForegroundColor Yellow
    exit 0
}
catch {
    Write-Host ""
    Write-Host "[运行异常] $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "欢迎将本窗口截图发到 GitHub Issues 或 B 站私信作者排查。" -ForegroundColor Yellow
    exit 1
}
