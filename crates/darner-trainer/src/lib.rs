//! Standalone Native PC Americas Mod Menu & Trainer engine (`Americas-PC-Menu`).
//!
//! Architecture:
//! - [`engine::install_with_hook`] scans all self-identifying GTA VI script natives in
//!   the mapped title PE and installs a verified per-frame update hook via any caller-supplied
//!   prologue hooker (e.g. `darner_loader::callhook::hook_entry` in Darner / VIctory-RTX).
//! - [`engine::on_tick_from_hook`] is the re-entrancy-guarded main-thread tick entrypoint.
//! - [`state`] provides the lock-free/mutex bridge shared with `frontend/darner-gpu/trainer.rs`
//!   (frosted glass rounded D3D12 HUD, `F4` / `R3 + D-Pad Right`) and
//!   `input/darner-hle/trainer_pad.rs` (gamepad shortcut & input capture).
//! - [`presets`] loads optional companion preset catalogs and user saved
//!   locations strictly outside the repository (`%LOCALAPPDATA%\darner\`).

pub mod engine;
pub mod hash;
pub mod memory;
pub mod offsets;
pub mod presets;
pub mod state;

pub use engine::{install_with_hook, on_tick_from_hook};
pub use offsets::id;
pub use state::{
    ClothingCatalogItem, Command, LiveItemEntry, MENU_OPEN, ModOption, PadAction, PadSample, SavedOutfit, Snapshot,
    TEXT_INPUT_OPEN, Toggles, WardrobePiece, WeatherItem, drain_pad_actions, is_enabled_env, is_menu_open,
    is_text_input_open, latest_pad_sample, mutate_toggles, presets as companion_presets, push_command,
    push_pad_action, reload_saved_locations, saved_locations, set_menu_open, set_text_input_open, set_toast,
    set_toast_bi, set_toast_level, snapshot, toggles, update_pad_sample,
};
