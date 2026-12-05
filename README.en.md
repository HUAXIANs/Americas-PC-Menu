# Americas-PC-Menu (Native PC GTA VI Mod Menu & Trainer · Frosted Glass D3D12 HUD)

> **[简体中文说明 (README.md)](README.md)** · **[Technical Architecture](docs/architecture.md)** · **[Latest Release](https://github.com/HUAXIANs/Americas-PC-Menu/releases/latest)**
>
> Standalone open-source repository for the **Native PC Americas Mod Menu & Trainer** targeting GTA VI (Xbox Series `v1.0.2.1` on Darner / VIctory-RTX). Features **100% feature parity** with XeMo's PS5 `Americas Menu v0.1.100`, **complete Simplified Chinese & English bilingual localization**, and a custom **frosted obsidian-glass rounded D3D12 HUD**.
>
> **Asset Policy**: This repository contains **zero game files, zero keys, zero extracted game name tables, and zero proprietary NVIDIA/AMD DLLs**. All script natives, clothing DB entries, inventory catalogues, weather tables, and vehicle look recipes are discovered dynamically at runtime. Licensed under **GPL-3.0-or-later**.

---

## Frosted-Glass Aerospace HUD Preview

<p align="center">
  <img src="docs/screenshots/01_root_zh.png" alt="Main Menu (Chinese)" width="48%">
  <img src="docs/screenshots/05_wardrobe_en.png" alt="Wardrobe Menu (English)" width="48%">
</p>
<p align="center">
  <img src="docs/screenshots/03_doors_zh.png" alt="Doors & Parts Breadcrumb" width="48%">
  <img src="docs/screenshots/04_modshop_zh.png" alt="Mod Shop Filter & Paced Upgrade" width="48%">
</p>

---

## Highlights

- **Aerospace-Glass D3D12 Overlay (`frontend/darner-gpu/trainer.rs` + `glass_alpha.patch`)**:
  - True 8-bit per-pixel anti-aliased alpha compositing (`overlay::draw_alpha`, SDR & HDR10 PQ safe) with smooth `r = 14px` rounded corners, soft ambient drop shadow, vertical obsidian-sapphire frosted glass gradient, and tapered glacier-cyan → aurora-mint top sheen.
  - Multi-level breadcrumbs, clickable `中文 / EN` language capsule, 4-pill telemetry dock (comma-grouped cash, wanted LED, XYZ coords, live ped/vehicle counts), recessed search capsule, hover highlight, glowing selection card, rounded pill badges, right-edge scrollbar, contextual per-row description strip, and severity-coded toast dock.
- **100% PS5 `Americas Menu v0.1.100` Parity (11 Categories / 22 Pages)**:
  - **Player**: God Mode (clean OFF restore), Auto-Revive, Heal + Repair, Refill Stamina, No-Clip Fly (5–150 m/s), Super Jump, Infinite Stamina, Super Run, Never Wanted / Police Off / Set 0–5★ / +1★, Invisibility, Clear Ped Tasks.
  - **Wardrobe & Outfits**: Live `g_ClothingDB` **Clothing Picker** with 7-slot filter & 1-click equip, **Saved Outfits** (snapshot before stripping & restore in 1 click), Strip Me, Strip Nearest Ped (50m), Copy Nearest Ped's Outfit, Read & Remove Single Piece.
  - **Weapons & Items**: Live `CInventoryCatalogueManager` sync merged with presets, 12-category filter, selectable quantity (`1 / 5 / 10 / 50`), typed name / `0xHash` grant, and Xbox 4-slot transaction gate unlock.
  - **Vehicle & Doors/Parts**: Spawn Vehicle, **Doors & Parts** submenu (individual Open/Close/Break 0–7 + Open/Shut All), **Engine On / Engine Off**, 5-preset Speed Boost (`30–130 m/s`), Spawn Inside, Vehicle God Mode, Warp Nearest/Last, Repair/Flip, Vehicle Jump, Next Preset Look, Spin Car.
  - **Mod Shop**: `ExpandLookSet` live compatible recipe scan, **Force Refresh Vehicle**, 7-category filter, paced sequential **Max Performance / Max All** queue with live progress readout & auto-refresh, plus Repair & Next Preset Look shortcuts.
  - **Teleport, World, Model Swap (+ Advanced), Money (Direct `CInventory` SwissTable Write), Fun (71 Real Explosion Types), Settings & Credits**.

---

## Quick Start

### Players (Ready-to-Run Binary)
1. Download `Americas-PC-Menu-v1.0.0-darner-win64.zip` from [Releases](https://github.com/HUAXIANs/Americas-PC-Menu/releases/latest) (pre-integrated into `VIctory-RTX v4.2.2`'s `darner.exe`).
2. Place `darner.exe` next to your legally dumped Xbox Series `1.0.2.1` `game_scarlett_master.exe`.
3. Press **`F4`** (keyboard) or **`R3 + D-Pad Right`** (gamepad) in-game. Press **`L`** or click the top-right pill to switch between Chinese and English. Set `DARNER_TRAINER=0` to disable.
4. Optional companion presets (strictly outside the repo): place at `%LOCALAPPDATA%\darner\americas_presets.json` following [docs/americas_presets.example.json](docs/americas_presets.example.json).

### Developers (Standalone Build & 1-Command Darner Integration)
`crates/darner-trainer` has **zero Darner workspace dependencies** and compiles/tests standalone:
```powershell
cargo test --workspace
```
Install directly into any Darner / VIctory / ReVIctory fork:
```powershell
.\scripts\install-into-darner.ps1 -DarnerRepo "C:\path\to\Darner" -Build
```

---

## Credits & License
- Original PS5 `Americas Menu v0.1.100`: **XeMo & James Reborn**
- PC Runtime Integration: **Darner** & **[VIctory-RTX](https://github.com/HUAXIANs/VIctory-RTX)**
- License: **GPL-3.0-or-later** ([LICENSE](LICENSE))
