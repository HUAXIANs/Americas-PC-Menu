# Americas-PC-Menu（GTA VI PC 端原生全功能修改器 · 磨砂玻璃 UI 版）

> **[English README](README.en.md)** · **[技术架构文档](docs/architecture.md)** · **[最新 Release 下载](https://github.com/HUAXIANs/Americas-PC-Menu/releases/latest)**
>
> 本仓库为 **GTA VI（Xbox Series `v1.0.2.1` via Darner / VIctory-RTX）原生 PC 端全功能修改器与模组套件** 的独立开源仓库，完整移植并补齐 PS5 原版 **Americas Menu `v0.1.100`** 全部功能，配备 **100% 简体中文 / English 双语界面** 与全新 **「自然 · 科技 · 优雅」磨砂玻璃圆角 D3D12 HUD**。
>
> **合规声明**：本仓库**不包含任何游戏文件、密钥、提取名称表或 NVIDIA/AMD 专有 DLL**，所有引擎原生函数、服装库、物品目录、天气与改装件均在运行时动态发现。开源协议为 **GPL-3.0-or-later**。

---

## 全新玻璃拟态前端预览

<p align="center">
  <img src="docs/screenshots/01_root_zh.png" alt="主菜单中文界面" width="48%">
  <img src="docs/screenshots/02_player_zh.png" alt="玩家选项开关与步进器" width="48%">
</p>
<p align="center">
  <img src="docs/screenshots/03_doors_zh.png" alt="车门与部件子菜单面包屑导航" width="48%">
  <img src="docs/screenshots/04_modshop_zh.png" alt="载具改装店分类筛选与分帧进度" width="48%">
</p>

---

## 核心特性一览

### 1. 全新「自然 · 科技 · 优雅」D3D12 玻璃拟态前端
- **真 8-bit 逐像素抗锯齿透明混合（HDR PQ / SDR 双兼容）**：通过 `overlay::draw_alpha` 实现真正平滑抗锯齿圆角卡片（`r = 14px`）、柔和悬浮外阴影、曜石蓝纵深磨砂玻璃渐变与冰川蓝 → 冰青 → 极光薄荷顶部微光高光线。
- **优雅信息层级与全输入方式**：
  - 顶部多级面包屑导航（`主菜单 › 载具控制 › 车门与部件`）+ 右上角可点击 `中文 / EN` 语言切换胶囊与页码胶囊。
  - 4 枚圆角实时遥测胶囊（千分位现金格式化如 `$1,245,000`、通缉红/绿状态灯、实时坐标、附近行人/载具计数）。
  - 内凹检索胶囊、发光左指示条选中卡片、鼠标悬停微亮反馈、薄荷绿 `● 开启` / 琥珀金 `‹ 参值 ›` / 冰青 `›` 圆角徽标、右侧极简滚动条。
  - 底部**逐行中文功能说明栏**（全部 22 个页面、117 项条目）+ 绿/黄/红状态灯 Toast 胶囊（120 条中英双语实时反馈）。

### 2. PS5 `Americas Menu v0.1.100` 100% 全功能补齐（共 11 大分类 / 22 个页面）

| 分类 | 核心功能 |
| --- | --- |
| **玩家选项** | 无敌模式（关闭干净还原）、倒地自动复活、一键回血并修车、一键回满体力、自由飞行（WASD/摇杆 + 空格/Ctrl + Shift/RT 冲刺，5–150 米/秒可调）、超级跳跃、无限体力、奔跑倍率、永不通缉 / 消警 / 设置 0–5 星 / +1 星、角色隐身、清除动作解卡 |
| **衣柜与穿搭** | **单件服装与配饰搭配**（直读引擎 `g_ClothingDB` 服装库 + 7 部位筛选 + 立即试穿）、**穿搭套装管理**（脱衣前保存当前快照，脱光后一键穿回）、一键脱光自己、一键脱光最近行人（50m）、**复制最近行人整套穿搭**、读取并单件脱除自己/路人任意部位 |
| **武器与物品** | **同步游戏实时物品目录**（`CInventoryCatalogueManager`）并与外部预设去重合并、**12 类武器/弹药/医疗/道具筛选**、自定义发放数量（`1 / 5 / 10 / 50`）、按名称或 `0x哈希` 发放、自动解锁并还原 Xbox 4 槽位交易门 |
| **载具控制** | 刷出载具（支持搜索与 `0x哈希`）、**车门与部件控制子菜单**（`0–7` 号主驾/副驾/后门/引擎盖/后备箱单独打开/关闭/拆卸 + 全开/全关）、**启动引擎 / 关闭引擎**、**5 档氮气推进速度**（30–130 米/秒）、刷出后自动上车、载具无敌、瞬移进最近/上一辆载具、修复/翻正、载具跳跃、切换预设涂装、旋转飞车 |
| **载具改装店** | 读取实车兼容改装件（`ExpandLookSet`）、**强制刷新载具外观**、**7 大改装分类筛选**、**分帧安全一键性能拉满 / 一键全套拉满**（每 8 帧安装 1 项 + 实时进度显示 + 自动刷新）、单项开关安装/卸载、内置快捷修车与预设涂装 |
| **位置传送** | 26 类全汉化地标分类浏览、全局跨分类搜索、向前 5m/25m、向上 50m、传送至最近行人旁、保存当前坐标至本地收藏文件与随时回传 |
| **世界与天气** | 时间小时调节与锁定时间、读取引擎实时天气表（35 种天气全中文映射）并持久切换、下一天气、世界时间流速（0.1x–2.0x）、行人密度与载具密度（0.00x–2.00x） |
| **角色模型替换** | **高级切换选项**（总是生成全新行人实体 + 切换后删除旧身体）、作为 NPC 刷出开关、快速切换露西亚/杰森/曼迪、克隆自己（分身 NPC）、接管最近行人、全模型库搜索与 `0x哈希` 切换 |
| **金钱管理** | 直接遍历角色 `CInventory` SwissTable 写入余额（自动处理 `$0` 起步栈），支持刷新余额、装满钱包（`$20,000`）、`+$1,000` / `+$5,000` / `+$10,000` / `+$100,000` / `+$1,000,000`（突破钱包上限直写）与清空现金 |
| **趣味娱乐** | 71 种真实爆炸类型（`0–70`）、前方 10 米爆炸、流星火雨、黑洞引力、行人加农炮、引爆周围载具、击倒周围行人、删除 80 米内载具/行人、一键清空 100 米区域 |
| **设置与致谢** | 简体中文 / English 实时热切换（按 `L` 或点击右上角胶囊）、重载本地坐标、已解析原生函数与引擎钩子实时计数 |

---

## 快捷键与操控

- **呼出 / 隐藏菜单**：键盘 **`F4`** 或 手柄 **`R3 + 方向键右`**
- **菜单导航**：`↑ ↓` / 手柄十字键选择 · `← →` 调节参数 · `回车 / A` 确认执行 · `Esc / Backspace / B` 返回上级 · 鼠标悬停与左/右键点击均原生支持
- **搜索与输入**：按 **`/`**、**`Tab`**、手柄 **`X`** 或直接点击搜索栏进入检索/输入名称或 `0x哈希`
- **切换中英双语**：按 **`L`** 或鼠标直接点击右上角 **`中文 / EN`** 胶囊按钮
- **完全关闭修改器**：设置环境变量 `DARNER_TRAINER=0`

---

## 使用方式

### 方式一：玩家开箱即用（推荐）
1. 前往 [Releases](https://github.com/HUAXIANs/Americas-PC-Menu/releases/latest) 下载 `Americas-PC-Menu-v1.0.0-darner-win64.zip`（已将本模组原生集成至 `VIctory-RTX v4.2.2` 的 `darner.exe`）并解压。
2. 将 `darner.exe` 放入你自己合法拥有的 Xbox Series `1.0.2.1` 游戏目录（与 `game_scarlett_master.exe` 同级）运行，进游戏后按 **`F4`** 即可使用。
3. （可选）如需自定义外部地标/载具/角色/物品清单，可参考 [docs/americas_presets.example.json](docs/americas_presets.example.json) 放置在仓库外的 `%LOCALAPPDATA%\darner\americas_presets.json`（启动时自动加载）。

### 方式二：开发者集成至任意 Darner / VIctory / ReVIctory 分支
本仓库的 `crates/darner-trainer` 零外部引擎依赖，可直接独立运行单元测试：
```powershell
cargo test --workspace
```
一键集成到任意本地 Darner 分支仓库：
```powershell
.\scripts\install-into-darner.ps1 -DarnerRepo "C:\path\to\Darner" -Build
```
或手动复制 `crates/darner-trainer`、`frontend/darner-gpu/trainer.rs`、`input/darner-hle/trainer_pad.rs` 并执行 `git apply patches/darner-integration.patch`。

---

## 致谢与许可
- **原版 PS5 模组致谢**：XeMo & James Reborn（PS5 `Americas Menu v0.1.100`）
- **PC 运行时基座**：Darner & [VIctory-RTX](https://github.com/HUAXIANs/VIctory-RTX)
- **开源协议**：GNU General Public License v3.0 or later ([LICENSE](LICENSE))
