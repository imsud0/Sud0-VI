# Sud0

**Sud0** is a unified Windows launcher and build suite (Desktop GUI + CLI) around the **VIctory-7900XTX** Xbox Series → Windows compatibility engine (`engine/`).

> **Important**: This repository contains **no game files, keys, or binaries**. You must supply your own unpacked Xbox Series copy of the title (`MicrosoftGame.Config`, `game_scarlett_master.exe`, and `.rpf` archives). Nothing from the game is ever stored inside this repository.

## Requirements

- **OS**: Windows 10 / 11 x64
- **CPU**: x86-64 with `AVX2`
- **GPU**: Direct3D 12 GPU supporting **Shader Model 6.6** and **Mesh Shaders**
- **RAM**: **64 GB recommended** (`40–46 GB` private memory measured in-world)
- **Build tools** (to compile `engine/`):
  - [Rust](https://rustup.rs/) (toolchain pinned in [engine/rust-toolchain.toml](engine/rust-toolchain.toml))
  - Visual Studio 2022 / Build Tools (**Desktop development with C++**)

## Folder Layout

```text
Sud0/
├── Sud0.bat              # Double-click to open the Desktop GUI
├── Sud0.ps1              # Unified GUI + CLI launcher
├── config.example.toml   # Sample configuration template
├── LICENSE               # GPL-3.0-or-later
└── engine/               # Compatibility runtime, shader compiler & scripts
```

## Quick Start

1. Double-click **`Sud0.bat`** (or run `powershell -ExecutionPolicy Bypass -File .\Sud0.ps1 -Mode cli` for the terminal menu).
2. In **1. Configuration & Paths**, select your game folder (containing `game_scarlett_master.exe` and `MicrosoftGame.Config`) and click **Save Config**.
   - Caches and saves are stored locally under `%LOCALAPPDATA%\Sud0\` (outside `engine/`).
3. In **2. System & Game Check**, click **System Check** to verify Rust, MSVC, GPU, RAM, and game files.
4. In **3. Build & Shaders**:
   - Click **Build Engine** (`diag` profile recommended first).
   - Click **Pre-translate Shaders** once per PC/GPU.
5. In **4. Launch**, click **Launch Game** from a **normal (non-Administrator)** PowerShell/user session so your GPU driver keeps its shader cache in your user profile.

## Controls (Keyboard Stand-In for XInput)

When no XInput controller is connected and the game window has focus:

| Keys | Controller |
|---|---|
| `W A S D` / `I J K L` | Left / Right Stick |
| `Arrow keys` | D-Pad |
| `Enter`, `Backspace`, `X`, `Y` | `A`, `B`, `X`, `Y` |
| `Q` / `E`, `Z` / `C` | Bumpers (`LB` / `RB`), Triggers (`LT` / `RT`) |
| `F` / `H` | Stick Clicks (`L3` / `R3`) |
| `Esc`, `Tab` | Menu, View |

## CLI Usage

```powershell
.\Sud0.ps1 -Mode check   -GameDir "D:\MyGameDump"
.\Sud0.ps1 -Mode build   -Profile diag
.\Sud0.ps1 -Mode shaders -GameDir "D:\MyGameDump"
.\Sud0.ps1 -Mode play    -GameDir "D:\MyGameDump" -Safe
```

## Credits & License

The underlying runtime, D3D12 backend, HLE services, and shader translator in `engine/` come from upstream contributors:

- **Marvisak/VIctory** — base loader, runtime services, D3D12 backend, and shader recompiler
- **fxceless/victory-fork** — world rendering & texture read-back improvements
- **avatarmanz/VIctory-7900XTX** — RDNA 3 performance & async submission pipeline
- **DexNom/VIctory**, **Belobug/VIctory-Belobug-AMD**, **FQY55kai/ZJOU-VICTORY**, **myokex/victory-amd**, **Geckomacabre**, **cxy0072019-sketch**, **Joshua Odom**, **Spexivus**, **joroyt**, **tightfall**

Licensed under **GPL-3.0-or-later** — see [LICENSE](LICENSE) and [engine/docs/asset-policy.md](engine/docs/asset-policy.md).
