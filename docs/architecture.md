# Americas-PC-Menu Technical Architecture

## 1. Module Separation

| Layer | Path | Responsibility |
| --- | --- | --- |
| **Trainer Engine** | `crates/darner-trainer/` | Standalone Rust crate (`0` Darner dependencies). Scans GTA VI script natives in the mapped PE, runs the re-entrancy-guarded main-thread tick, executes all 11 categories of RAGE 9 operations, and shares lock-free state. |
| **Frosted-Glass D3D12 HUD** | `frontend/darner-gpu/trainer.rs` + `glass_alpha.patch` | Native D3D12 bilingual (`中文` / `English`) aerospace-glass overlay (`overlay::draw_alpha` per-pixel 8-bit AA alpha, SDR & HDR PQ safe, mouse hover + keyboard + gamepad navigation). |
| **Gamepad & Input Router** | `input/darner-hle/trainer_pad.rs` + `gameinput.patch` | Observes slot-0 gamepad for `R3 + D-Pad Right`, routes D-Pad/A/B/X/LB/RB navigation with held-key repeat, forwards analog sticks/triggers for No-Clip & Super Jump, and swallows game input while open. |
| **Integration Glue** | `patches/darner-integration.patch` + `scripts/install-into-darner.ps1` | Hooks `darner_trainer::install_with_hook` inside `apps/darner/src/run.rs` right after PE imports bind and before title threads start. |

## 2. Verified Xbox Series (`game_scarlett_master.exe` v1.0.2.1) Subsystems

All offsets are validated against the build BLAKE3 digest in `crates/darner-trainer/src/offsets.rs`:

- **Script Native Scanner**: Dynamically scans self-identifying native registration stubs across the mapped title PE (`3,400+` / `6,800+` natives resolved at runtime with zero static name tables).
- **Money (`CInventory` SwissTable Direct Write)**: Walks the player's primary `CInventory` SwissTable (`inv->data +0x60/+0x68`) to directly read/write live cash (`[item + 0x18]`), automatically bootstrapping a cash stack through the temporarily unlocked transaction gate when starting from `$0`.
- **Weapons & Items (`CInventoryCatalogueManager +0x9df78e0` + Transaction Gate `+0xabb6920`)**:
  - Enumerates live in-game catalogue entries (`mgr +0x58` array, `mgr +0x60` count, stride `0x68`) merged with optional user presets.
  - Temporarily unlocks and cleanly restores the 4-slot Xbox transaction gate (`+0xabb6920`, stride `0xc58`) around `give_item_core (+0x4dd290)` with `0xc0000001` owner fallback callbacks.
- **Wardrobe, Naked, Outfits & Clothing Picker**:
  - `get_ped_comp7 (+0x50a16e0)` + inline chunk layout (`+0x168`) for reading worn pieces.
  - Full async appearance rebuild pipeline (`+0x1ad8d40`, `+0x1ad8e10`, `+0x1ad8ab0`, `+0x27993d0`, `+0x27782f0`, `+0x27724c0`).
  - Live `g_ClothingDB (+0xab566c0)` SwissTable enumeration (`cloth_lookup +0x65fb0`) and single-piece equipping via `appearance_add_piece (+0x2775560)`.
- **Vehicle Engine, Doors & Mod Shop**:
  - Engine On/Off via `SET_VEHICLE_ENGINE_ON (0x3465_d187_49b3_05eb)`.
  - Doors & Parts via `get_veh_door_comp (+0x4f1bf10)` and `set_veh_door_angle (+0x1aba480)`.
  - Mod Shop via `get_veh_look_comp (+0x4e68150)`, `g_VehLookSetDB (+0xa922f20)`, `ExpandLookSet (+0x32ec820)` / `rage_free (+0x4d9c130)`, `g_VehRecipeDB (+0xab83eb8)`, Force Refresh (`vtable[4]` + `look_comp[+0x4e9] |= 2`), and paced sequential upgrade queue (1 recipe every 8 ticks).
- **Model Swap & Fun**:
  - Async `REQUEST_MODEL` + `CREATE_PED (0xb6c9_bc96_1ebc_05dd)` with Lucia / Jason / Mandy quick swaps, Clone of Me, NPC spawner, and Advanced swap flags.
  - Real explosions via `ADD_OWNED_EXPLOSION (0x9b2b_2fe9_27b5_6e85)` (`0–70` types), `set_ped_health (+0x1971180)`, and `delete_entity (+0x9ea7e0)`.

## 3. Glassmorphic D3D12 Overlay Pipeline

`overlay.rs` adds a 10th root constant mode (`s2 = 1` via `overlay::draw_alpha`):

```hlsl
return float4(c.rgb, s2 != 0 ? (c.a * solid) : (c.a > 0.5 ? 1.0 : solid));
```

- Existing `F1` / `F3` overlays keep `s2 = 0` untouched.
- `Canvas::pack_glass_rgba` computes a signed-distance rounded rectangle (`r = 14px`) with smooth anti-aliased edge coverage, downward-offset cubic ambient drop shadow outside the card, translucent obsidian-sapphire glass interior (`alpha = 228`), and luminance-adaptive opacity boost on glyphs/accents so text stays crisp over bright daylight sky and neon night scenes alike in both SDR and HDR10 PQ.
