#!/usr/bin/env bash
set -euo pipefail

# 《光明力量 III 特典盘》简体中文汉化版 v1.0.0 一键打补丁脚本 (macOS / Linux)
# 用法: ./apply_patch_macos_linux.sh [日文原盘所在目录]

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${1:-$SCRIPT_DIR}"
OUT_DIR="${2:-$SCRIPT_DIR/output_sf3_premium_cn_v1.0.0}"

ORIG_T1_SHA="f024e086293812f0dfa0b46626a9235ef0d54397d1b4a42d2f56036833da358a"
ORIG_T2_SHA="f5b6d03d99bb85f42066a4691df5b43cc4e64f792e434e38d68ebf15f10ea047"
EXP_OUT_T1_SHA="dd2497fe97721108c8a925becb75e03d892e4ab8839ee22597c61401fa112749"

PATCH_FILE="$SCRIPT_DIR/sf3_premium_disc_cn_v1.0.0_track1.xdelta"
if [[ ! -f "$PATCH_FILE" ]]; then
  echo "❌ 找不到补丁文件：$PATCH_FILE"
  echo "   请先从 GitHub Releases 下载 sf3_premium_disc_cn_v1.0.0_track1.xdelta 并放在脚本同目录。"
  exit 1
fi

if ! command -v xdelta3 >/dev/null 2>&1; then
  echo "❌ 未检测到 xdelta3，请先安装："
  echo "   macOS : brew install xdelta"
  echo "   Ubuntu: sudo apt install xdelta3"
  exit 1
fi

sha256_of() {
  if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    sha256sum "$1" | awk '{print $1}'
  fi
}

echo "🔍 正在目录中查找 Redump 日文原盘 Track 1 & Track 2：$SRC_DIR"
FOUND_T1=""
FOUND_T2=""
shopt -s nullglob
for f in "$SRC_DIR"/*.bin "$SRC_DIR"/*.BIN; do
  h="$(sha256_of "$f")"
  if [[ "$h" == "$ORIG_T1_SHA" ]]; then
    FOUND_T1="$f"
  elif [[ "$h" == "$ORIG_T2_SHA" ]]; then
    FOUND_T2="$f"
  fi
done
shopt -u nullglob

if [[ -z "$FOUND_T1" ]]; then
  echo "❌ 未找到校验匹配的日文原盘 Track 1（期望 SHA-256: $ORIG_T1_SHA）"
  echo "   请确认提供的是 Redump 标准双轨 BIN/CUE 日文原版镜像。"
  exit 1
fi

echo "✅ 已匹配原盘 Track 1: $(basename "$FOUND_T1")"
mkdir -p "$OUT_DIR"

OUT_T1="$OUT_DIR/Shining Force III Premium Disc (CN v1.0.0) (Track 1).bin"
OUT_T2="$OUT_DIR/Shining Force III Premium Disc (CN v1.0.0) (Track 2).bin"
OUT_CUE="$OUT_DIR/Shining Force III Premium Disc (CN v1.0.0).cue"

echo "🛠️  正在应用 xdelta3 差分补丁..."
xdelta3 -f -d -s "$FOUND_T1" "$PATCH_FILE" "$OUT_T1"

echo "🔍 正在校验成品 Track 1 SHA-256..."
GOT_SHA="$(sha256_of "$OUT_T1")"
if [[ "$GOT_SHA" != "$EXP_OUT_T1_SHA" ]]; then
  echo "❌ 成品校验不匹配！"
  echo "   期望: $EXP_OUT_T1_SHA"
  echo "   实际: $GOT_SHA"
  exit 1
fi
echo "✅ Track 1 校验通过 ($GOT_SHA)"

if [[ -n "$FOUND_T2" ]]; then
  cp "$FOUND_T2" "$OUT_T2"
  echo "✅ 已复制原盘 Track 2（音轨与原盘 100% 一致）"
else
  echo "⚠️  未在源目录自动找到 Track 2，请手动将原盘 Track 2 复制为："
  echo "   $OUT_T2"
fi

printf 'FILE "Shining Force III Premium Disc (CN v1.0.0) (Track 1).bin" BINARY\r\n  TRACK 01 MODE1/2352\r\n    INDEX 01 00:00:00\r\nFILE "Shining Force III Premium Disc (CN v1.0.0) (Track 2).bin" BINARY\r\n  TRACK 02 AUDIO\r\n    INDEX 00 00:00:00\r\n    INDEX 01 00:02:00\r\n' > "$OUT_CUE"

echo ""
echo "🎉 汉化版 v1.0.0 构建完成！输出目录："
echo "   $OUT_DIR"
echo "👉 使用模拟器加载 .cue 文件即可开始体验！"
