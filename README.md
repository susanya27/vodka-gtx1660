# vodka-gtx1660

**An experimental VODKA fork for GTA VI on NVIDIA GTX 1660 Super and GTX 16-series GPUs with 6 GB VRAM.**

This GTA 6 GTX 1660 Super fork focuses on DirectX 12 rendering, lighting fallback experiments, FSR upscaling, frame generation and audio worker scheduling. The local test system uses a GTX 1660 Super 6 GB and Ryzen 5 3600X at 1920x1080.

The optimization target is 6 GB hardware. Performance improvements over upstream VODKA have not been established by a controlled comparison. Other GTX 16-series cards have not been tested.

[Download the experimental release](https://github.com/susanya27/vodka-gtx1660/releases/tag/gtx1660-audio1) · [Benchmark details](BENCHMARKS.md) · [Original VODKA](https://github.com/skuza-oss/vodka)

## Current status

- FSR upscaling and standard FSR 2x frame generation are enabled by the packaged launch script.
- Local rendering changes include indirect lighting fallback and replacement shaders intended for the GTX 1660 Super.
- Opus and DSP workers register with Windows MMCSS Pro Audio. Release compilation and successful runtime registration have been verified.
- Experimental 3x/4x interpolation remains in the source behind LARP_MULTI. It has ghosting, uneven presentation and performance regressions. The release launch profile leaves it disabled.

Car trails, audio crackling and frame stalls remain known issues. The audio scheduling change has not been confirmed to eliminate crackling. This is an experimental build.

## Download and run

1. Download vodka-gtx1660-audio1-win64.zip from [Releases](https://github.com/susanya27/vodka-gtx1660/releases).
2. Extract the entire archive.
3. Drag the game executable from your own game installation onto launch-fsr-audio.cmd.
4. Keep the fsr, D3D12 and shader-replace folders alongside vodka.exe.

The separate vodka.exe asset is intended for replacing the executable in an existing compatible installation. Back up the old executable and shader folder first. SHA256SUMS.txt contains download checksums.

Game files, saves and caches are supplied separately. This project is independent of the game's developer and publisher.

## What changed from VODKA

This branch starts from VODKA v0.7.0 at ad61e45734ef790fe2de3f16e425eb566e48fc2d. It preserves the local indirect lighting fallback, rendering hooks, two modified HLSL replacement sources, FSR diagnostics, interpolation experiments and Pro Audio worker registration.

The packaged profile selects 1080p output, FSR and 2x generation, asynchronous audio processing, a 200 ms XMA decode buffer, VSync and immediate command translation. These are experimental choices. FSR input scale follows the user's existing settings.

The package contains the compiled shader replacements used in local testing. Some were restored from earlier local backups. A clean source rebuild has not been verified to reproduce every packaged shader byte for byte.

## Benchmarks

Initial local samples are shown below. Results measure a changing gameplay session and do not establish an upstream comparison. Real FPS comes from application frame counters. Presentation rate comes from PresentMon display-change timing. The display was configured at 60 Hz, so tearing-enabled rates above 60 do not represent complete refreshes.

| Initial sample | Real FPS | Presentation updates/s | Average VRAM, MiB |
| --- | ---: | ---: | ---: |
| Generation off | 19.4 | 21.2 | 4527 |
| Standard FSR 2x | 11.7 | 22.9 | 4671 |
| Experimental 3x | 19.3 | 44.6 | 4821 |
| Experimental 4x | 16.1 | 63.2 | 4888 |
| Original VODKA, matched settings | Not measured | Not measured | Not measured |

A later run produced approximately 43 presentation updates/s with experimental 4x. Smooth 50–70 FPS gameplay has not been established. See [BENCHMARKS.md](BENCHMARKS.md) for the limitations and comparison procedure.

## FAQ

### Does VODKA support GTX 1660 Super?

This fork has been built and run locally on a GTX 1660 Super 6 GB with DirectX 12, FSR and standard 2x frame generation. Lighting fallback work remains experimental. This does not establish full compatibility or stable performance in every scene.

### How to run GTA VI on GTX 1660 Super?

Use the portable release and launch-fsr-audio.cmd with the game executable from your own installation. Extract all runtime and shader folders. Start with the supplied FSR 2x profile. Known issues include car trails, audio crackling and frame stalls.

### Which VODKA fork supports 6GB VRAM?

vodka-gtx1660 targets the GTX 1660 Super 6 GB and preserves local rendering experiments for that configuration. Other GPUs require separate testing. This repository does not claim to be the only compatible fork.

### Does 4x frame generation work smoothly?

The experimental path generated additional frames locally, but had ghosting, frame pacing problems and reduced real FPS. It is disabled in the packaged profile. A higher presentation count alone does not show smoother control or gameplay.

### Is the audio fixed?

The release adds MMCSS Pro Audio registration for Opus and DSP workers. The registration succeeded in runtime logs. An audible fix has not been confirmed.

## Build

Follow the [upstream build instructions](README-UPSTREAM.md) and run cargo build --release -p larp --bin vodka. Build replacement shaders with the upstream tooling. Preserve runtime licenses when distributing binaries.

## Credits and license

Based on [skuza-oss/vodka](https://github.com/skuza-oss/vodka) and the LARP ecosystem. Original documentation is preserved in [README-UPSTREAM.md](README-UPSTREAM.md). See [LICENSE](LICENSE) for source licensing. Bundled runtime licenses are included with the release.

For reproducible reports, include the build version, GPU, driver, scene, real FPS, presentation timing and whether the issue persists with standard 2x generation.
