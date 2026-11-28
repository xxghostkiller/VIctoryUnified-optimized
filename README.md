# VIctoryUnified v2.0

VIctoryUnified is a Windows x64 compatibility layer based on VIctory and cool_fox. It runs the Xbox Series title from a game dump you supply. This source release contains the runtime, graphical launcher and build and setup scripts.

## Build and start

Install Rust via rustup, Git, and Visual Studio Build Tools with the **Desktop development with C++** workload and a Windows SDK. From the extracted source directory:

```powershell
cargo build --workspace --locked --release
.\target\release\VIctoryUnified.exe
```

Choose the folder containing `game_scarlett_master.exe` in the launcher. Keep the locally built `victory.exe` beside the launcher. Use `.\START.bat` for the command-line fallback or `.\START.bat warm` to translate shaders with exactly six workers. Settings, saves, logs and shader caches default to a versioned directory under `%LOCALAPPDATA%\VIctoryUnified\v2.0`.

See [BUILD.md](BUILD.md) for verification commands, hardware and runtime dependencies. See [THIRD_PARTY.md](THIRD_PARTY.md) for credits and licenses.

## Features and verification

| Feature | Status |
| --- | --- |
| Graphical launcher | Play, Graphics, Performance and Tools pages, with Balanced, Max performance and Quality presets |
| Shader cache warming | Six workers in the launcher and batch fallback |
| Native DLSS Frame Generation | Experimental. Streamline handles generated presents while FSR supplies upscaling. Frame generation is off by default |
| DLSS upscaling and optional FSR Frame Generation through OptiScaler | Optional runtime setup from a pinned release |
| NVIDIA Smooth Motion and ray tracing | Experimental options |
| CPU placement, split submission, offline preparation and Reflex sleep | Preserved as opt-in engine switches |

A 60 Hz frame interval applies to menus and videos where supported. Generated presents are separate from rendered gameplay frames. See [PROGRESS.md](PROGRESS.md) for historical measurements and the scope of source verification.

Licensed under GPL-3.0-or-later. See [LICENSE](LICENSE) and the [asset policy](docs/asset-policy.md).

<!-- RTX-PROFILE-START -->
## Experimental RTX optimization profile

A community launcher configuration for VIctoryUnified v2.0, aimed at NVIDIA laptop GPUs with 8 GB VRAM. This is performance tuning, not a new emulator engine. Upstream: [Keel62155/VIctoryUnified](https://github.com/Keel62155/VIctoryUnified). All upstream license terms, credits and third-party notices remain applicable.

### Observed results

Single-machine, informal observations on Windows 11, Intel Core i9, RTX 4070 Laptop (8 GB), 16 GB RAM. Scenes, software versions and cache state differ; these are not controlled benchmarks or guarantees.

| Scenario | Observed FPS |
| --- | ---: |
| Earlier build | Around 3 |
| Active gameplay, tuned | 19-25 native |
| Standing still | 25-30 native |
| Initial cutscenes | 8-15 native |
| Warmed-up cutscenes | 13-30 native |
| Lossless Scaling X2 example | 25 input / 49 output |

Occasional dips to 8 FPS, roughly one-second stutters and rendering defects remain. Generated frames do not increase simulation speed or input responsiveness. The exact buffer and prefetch settings used for every observation were not recorded; the supplied profile is a starting point, not a verified reproduction.

### Setup

1. Follow the upstream build and dependency instructions, including its documented PC FSR library requirement. Use only title files you are authorized to use; no title files are supplied here.
2. Build from the repository root: `cargo build --workspace --locked --release -j 4`.
3. In normal PowerShell, set `$env:VICTORY_GAME_DIR` to your authorized local title folder.
4. Run `.\RTX-Optimized.cmd warm` to prepare the shader cache, then `.\RTX-Optimized.cmd` to launch. The existing `START.bat` performs the actual work.
5. Optional: use your own licensed Lossless Scaling in windowed mode, with X2 frame generation and scaling off. Test native performance first. Do not stack frame generation systems.

Profile defaults: Series S, 50% render scale, four translation threads, 1024 MB card buffer, 1024 MB BAR setting where supported, reduced ambient lighting, 30 FPS timing target, synchronized texture uploads. The card buffer and advance-upload settings may be overridden via environment variables. No shader cache or save files are deleted by this launcher.

### Contribute

Open an issue or discussion with GPU/VRAM, CPU, RAM, Windows and driver versions, fork commit, settings, scene, native FPS, generated FPS (if used), and stuttering/texture symptoms. Repeat the same scene after warming the cache when possible. Share only sanitized logs and your own benchmark data; do not upload proprietary title files, extracted assets, game-derived shader caches, credentials, saves or third-party executables.

<!-- RTX-PROFILE-END -->
