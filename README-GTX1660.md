# VODKA GTX 1660 Super custom build

Based on VODKA v0.7.0, commit ad61e45734ef790fe2de3f16e425eb566e48fc2d.

This branch preserves the local DirectX 12 rendering changes, indirect lighting fallback, shader replacements, FSR integration experiments and audio worker changes.

## Audio change

Opus and DSP workers register with Windows MMCSS Pro Audio through the existing audio worker registration. Release compilation succeeded. Runtime logs confirmed critical=true and mmcss=true. Elimination of crackling has not been confirmed.

## Frame generation

The launch profile uses FSR upscaling and standard FSR 2x frame generation. Experimental motion-vector interpolation for 3x/4x is included in the source behind LARP_MULTI. It has ghosting, uneven presentation and performance regressions. Leave LARP_MULTI unset for normal use. It does not use Lossless Scaling.

LARP_FSR_CURRENT_ONLY is a diagnostic switch. Leave it unset or set to 0. Setting it to 1 resets upscale history every frame and reduces temporal image quality.

## Build and run

Build using the upstream Windows build instructions and cargo build --release -p larp --bin vodka. Preserve the upstream runtime DLL folders and shader-replace folder beside the executable.

The optional launch-fsr-audio.cmd accepts the legally obtained game executable as its first argument and runs target/release/vodka.exe with FSR and 2x generation. Save data and user settings are not distributed.

## Known limitations

Car trails, audio crackling and frame stalls remain unresolved. A higher presentation count does not establish smooth gameplay. GTX 1660 Super 6 GB, Ryzen 5 3600X and 1920x1080 were used for local tests. This branch is experimental.

Game files, saves, logs, credentials and third-party runtime binaries are excluded.
