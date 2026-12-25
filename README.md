# 《光明力量 III 特典盘》简体中文汉化补丁 v1.0.0

> **Shining Force III Premium Disc (Japan) — Simplified Chinese Translation Patch (v1.0.0)**  
> 作者：**isan**（[B 站主页](https://space.bilibili.com/7878035)）

本仓库发布世嘉土星经典名作 **《光明力量 III 特典盘》（Shining Force III Premium Disc）** 的 **简体中文汉化版 v1.0.0** 纯差分补丁（`.xdelta`）。

> ⚠️ **重要声明（请先阅读）**  
> 本仓库与 Releases **仅提供原创汉化差分补丁、打补丁脚本与说明文档，绝不包含任何世嘉（SEGA / Camelot）原版游戏光盘镜像（ROM / ISO / BIN）**。使用前请自备正版日文特典盘备份镜像（Redump 标准 BIN/CUE）。
>
> 🧪 **测试状态与 Bug 反馈提示**  
> 本汉化版 v1.0.0 已完成全盘数据校验与核心模式实机验证，但**尚未进行全流程全面实测**。如你在实机或模拟器游玩过程中遇到任何文本错位、显示异常或运行 Bug，非常欢迎通过 **[GitHub Issues](../../issues)** 或在 **[B 站私信作者](https://space.bilibili.com/7878035)** 反馈（建议附上截图及所用模拟器/设备信息），作者会持续跟进修复！
>
> 💬 **打补丁协助与交流**  
> 如果对打补丁流程不太熟悉、操作过程中遇到困难或有其他使用问题，除了提交 **[GitHub Issues](../../issues)** 外，也可以直接在 **[B 站私信作者](https://space.bilibili.com/7878035)** 交流求助。

---

## 📸 汉化实机界面预览

| 标题界面（汉化版 v1.0.0） | 主模式选择菜单 |
| :---: | :---: |
| ![标题界面](docs/previews/01_title_logo_v100.png) | ![主模式选择菜单](docs/previews/02_mode_select_v100.png) |

| 影像选择菜单 | 设定原画集 · 手柄操作说明 |
| :---: | :---: |
| ![影像选择菜单](docs/previews/03_movie_select_v100.png) | ![手柄操作说明](docs/previews/04_illust_gamepad_v100.png) |

---

## ✨ v1.0.0 汉化特性一览

- **100% 原汁原味原版数值与玩法**：零汇编逻辑改动，完整保留 1998 年原盘体验与存档兼容。
- **全盘文本 100% 简体中文化（0 条未译日文、0 个模糊回退字）**：
  - 全 7 个活跃 `X5*.BIN` 文本包（含 15 处特典独占「特别战斗」Boss/敌人槽位、74 首 BGM 曲名、87 位角色语音名、110 幅设定原画标题与分类标签）。
  - 全部采用 12×12 清晰点阵字库，严格守住土星 64 KB 内存与扇区窗口上限。
- **全套图形界面无痕汉化**：
  - 标题画面 `LOGO.SPR`：零遮挡保留三大主角与 `PREMIUM DISC` 主标。
  - 主菜单与影像菜单（`MODESEL.SPR` / `MOVIESEL.SPR` / `MOVSEL2.SPR`）：保留原紫霞云层与金属质感。
  - 原画集手柄操作图与浮标（`X1ILLUST.BIN`）及返回按钮（`X1MOVSEL.BIN`）：无损 16-bit LZSS 原地压缩替换。
- **标准光盘级扇区校验**：
  - 全量重算改动扇区的 ECMA-130 EDC / P-ECC / Q-ECC（共 318 个扇区），并采用**纯英文 ASCII 镜像文件名与标准 `.cue`**，全面兼容 **SSF（含 PreviewVer R37CH 等各版本）/ Mednafen / RetroArch (Beetle Saturn) / Yaba Sanshiro / 实机光驱或 ODE（Fenrir / Satiator / Saroo 等）**。

---

## 📦 下载补丁

请前往右侧 **[Releases 页面](../../releases/latest)** 下载：
- 推荐下载打包好的 **`SF3_Premium_Disc_CN_v1.0.0_Patch.zip`**（已内置官方开源 `xdelta3.exe`、`.xdelta` 补丁、`.cue` 文件与一键打补丁脚本，Windows 用户解压即可直接双击使用），或单独下载 `sf3_premium_disc_cn_v1.0.0_track1.xdelta`。

---

## 🔍 所需原版日文盘校验信息（Redump 标准）

本补丁仅适用于 **Redump 标准双轨（Track 1 + Track 2）日文原版镜像**（Redump ID `6106979`）。  
**Track 2（音轨）与原盘 100% 字节一致，无需打补丁，直接复制即可。**

| 文件 | 字节大小 | SHA-256 | MD5 |
| :--- | ---: | :--- | :--- |
| **原盘 Track 1** `Shining Force III Premium Disc (Japan) (Track 1).bin` | `555,869,328` | `f024e086293812f0dfa0b46626a9235ef0d54397d1b4a42d2f56036833da358a` | `0cde397b0f369631e4051e1f76ccfc25` |
| **原盘 Track 2**（原样保留） `Shining Force III Premium Disc (Japan) (Track 2).bin` | `1,818,096` | `f5b6d03d99bb85f42066a4691df5b43cc4e64f792e434e38d68ebf15f10ea047` | `d4048c1e705f5c576dbd3dcdda9b9c19` |

---

## 🛠️ 打补丁教程（3 种方式任选）

### 方式一：图形界面（推荐 Windows / macOS 新手使用）

1. 下载免费的开源补丁工具 **[Delta Patcher](https://github.com/marco-calautti/DeltaPatcher/releases)**（支持 Windows / macOS / Linux）。
2. 打开 Delta Patcher：
   - **Original file**：选择你的日文原盘 `Shining Force III Premium Disc (Japan) (Track 1).bin`
   - **XDelta patch**：选择下载好的 `sf3_premium_disc_cn_v1.0.0_track1.xdelta`
   - 点击齿轮图标勾选备份原文件（可选），然后点击 **Apply patch**。
3. 将生成好的新 Track 1 重命名为：
   `Shining Force III Premium Disc (CN v1.0.0) (Track 1).bin`
4. 把原盘的 `Track 2.bin` 复制一份到同一文件夹，重命名为：
   `Shining Force III Premium Disc (CN v1.0.0) (Track 2).bin`
5. 把补丁包里的 `Shining Force III Premium Disc (CN v1.0.0).cue` 放入同一个文件夹，用模拟器加载 `.cue` 文件即可开玩！
   > 💡 成品采用纯英文 ASCII 文件名，彻底避免 **SSF 模拟器**（使用 Windows ANSI 代码页 `fopen` 读取 `.cue`）及部分实机 ODE 因 UTF-8 中文名报「文件打开错误」的问题。

---

### 方式二：macOS / Linux 一键脚本（自动校验原盘 & 成品哈希）

1. 先安装 `xdelta3`：
   - macOS：`brew install xdelta`
   - Ubuntu / Debian：`sudo apt install xdelta3`
2. 解压 `SF3_Premium_Disc_CN_v1.0.0_Patch.zip`，将原盘的 `Track 1.bin` 和 `Track 2.bin` 放在同一目录（或通过参数指定目录），在终端运行：

```bash
chmod +x apply_patch_macos_linux.sh
./apply_patch_macos_linux.sh "/你的/日文原盘目录"
```

脚本会自动完成：**原盘 SHA-256 校验 → 打补丁生成汉化版 Track 1 → 复制 Track 2 → 生成 `.cue` → 成品 SHA-256 校验**。

---

### 方式三：Windows 一键脚本（推荐，压缩包已内置 `xdelta3.exe`）

1. 从 Releases 下载 **`SF3_Premium_Disc_CN_v1.0.0_Patch.zip`** 并**完整解压**到任意文件夹（包内已自带官方原版 `xdelta3.exe` v3.1.0，无需安装任何运行库或额外软件）。
2. 将你的日文原盘 `Track 1.bin`、`Track 2.bin` 放进同一个文件夹（脚本支持按 Redump 文件名或精确字节大小自动识别，并自动校验 SHA-256）。
3. 直接双击运行 `apply_patch_windows.bat`（会调用同目录的 `apply_patch_windows.ps1`），等待几秒即可自动完成校验、打补丁与生成 `.cue`！
   > 注：如你的原盘镜像不是 Redump 标准双轨格式，脚本窗口会停留并直接列出当前目录镜像的实际字节数与 SHA-256，方便排查，绝不会闪退。

---

## ✅ 成品校验值（打完补丁可核对）

| 文件 | SHA-256 |
| :--- | :--- |
| `sf3_premium_disc_cn_v1.0.0_track1.xdelta`（补丁本身） | `89b3c64744a98027b55bec779d827ed2c0fd297418a1011b3b5e55097307a666` |
| `Shining Force III Premium Disc (CN v1.0.0) (Track 1).bin`（成品 Track 1） | `dd2497fe97721108c8a925becb75e03d892e4ab8839ee22597c61401fa112749` |
| `Shining Force III Premium Disc (CN v1.0.0) (Track 2).bin`（原样复制 Track 2） | `f5b6d03d99bb85f42066a4691df5b43cc4e64f792e434e38d68ebf15f10ea047` |

---

## ❓ 常见问题（FAQ）

- **Q：打补丁时提示 `XD3_INVALID_INPUT` / 校验失败怎么办？**  
  A：说明你的源镜像不是 Redump 标准 `MODE1/2352` 双轨格式（例如误用了 `.iso`、`.chd` 或单轨合并镜像）。如果手头是 `.chd`，可先用 `chdman extractcd` 还原回标准 BIN/CUE 再核对上方 SHA-256。
- **Q：使用 SSF 模拟器（如 `SSF PreviewVer R37CH`）加载 `.cue` 报错「文件打开错误」怎么办？**  
  A：**最新版补丁包已根治此问题**——成品与 `.cue` 已统一改为纯英文 ASCII 文件名，直接加载 `Shining Force III Premium Disc (CN v1.0.0).cue` 即可（确认 SSF 的 **Option → Peripheral → Area** 设为 **Japan**）。如果你使用的是早先下载的中文文件名 `.cue`，只需用 Windows 记事本打开该 `.cue` →「另存为」→ 将编码从 `UTF-8` 改为 **`ANSI`** 覆盖保存，或将 `.bin` 和 `.cue` 改为纯英文名并同步修改 `.cue` 内的文件名即可。
- **Q：模拟器加载 `.cue` 报错找不到文件？**  
  A：请确保 `.cue`、`(Track 1).bin`、`(Track 2).bin` 三个文件在**同一个文件夹**，且文件名与 `.cue` 内部引号中的名称完全一致。
- **Q：推荐用什么模拟器运行？**  
  A：PC / macOS 推荐 **SSF（PreviewVer R37CH 等）**、**Mednafen** 或 **RetroArch（Beetle Saturn 核心）**；移动端推荐 **Yaba Sanshiro 2** 或兼容土星核心；请加载 **`.cue`** 文件而不是 `.bin`。
- **Q：不太熟悉打补丁流程，操作遇到困难怎么办？**  
  A：建议先按上方「方式一（Delta Patcher 图形界面）」逐步操作；如果仍然卡住或报错，欢迎在 **[GitHub Issues](../../issues)** 附上截图留言，或直接在 **[B 站私信作者](https://space.bilibili.com/7878035)** 获取协助。

---

## 📜 版权与免责声明

- 《Shining Force III》（光明力量 III）及特典盘之商标、程序、美术、音乐与原版版权均归 **SEGA / Camelot** 所有。
- 本项目为非盈利性质的怀旧游戏本地化爱好分享，严禁将本补丁或打补丁后的镜像用于任何商业倒卖、付费网盘引流等盈利行为。
- 仓库内脚本与文档遵循 [MIT License](LICENSE)。
