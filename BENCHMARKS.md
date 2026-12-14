# Local benchmark notes

Hardware was GTX 1660 Super 6 GB, Ryzen 5 3600X and 16 GB system RAM, with 1920x1080 output. FSR rendered at 1472x832 during these samples.

## Initial run

| Mode | Real FPS | Real frame time, ms | Presentation updates/s | Average display interval, ms | P99 display interval, ms | Maximum display interval, ms | Mean total GPU memory, MiB |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Off | 19.42 | 51.49 | 21.20 | 47.16 | 116.70 | 278.75 | 4527 |
| 2x | 11.74 | 85.20 | 22.90 | 43.67 | 434.26 | 2632.08 | 4671 |
| 3x | 19.34 | 51.70 | 44.57 | 22.43 | 199.96 | 499.96 | 4821 |
| 4x | 16.06 | 62.28 | 63.20 | 15.82 | 67.46 | 245.77 | 4888 |

## Later run with VSync and immediate command translation

| Mode | Real FPS | Presentation updates/s | P99 display interval, ms | Maximum display interval, ms | Mean total GPU memory, MiB |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2x | 16.99 | 34.03 | 49.96 | 66.74 | 5140 |
| 3x | 14.43 | 43.21 | 50.10 | 150.01 | 5022 |
| 4x | 11.06 | 43.29 | 66.68 | 183.40 | 5049 |

## Interpretation

These are exploratory samples from a changing session. They are not a controlled comparison between releases or frame generation modes. Scene changes, warmup, streaming and severe system RAM pressure affected the results. Some values were collected over slightly different time windows.

PresentMon 2.6.1 display-change intervals were used for presentation rate. Application counters supplied real FPS. NVIDIA-SMI sampled total GPU memory, including other processes, every 500 ms. Capture windows were approximately 21 seconds after a short mode transition.

The 60 Hz display and tearing in the initial run limit interpretation. Presentation updates above 60/s can include partial screen updates. Neither this metric nor application generation counters verify the visual quality of intermediate frames.

Input-to-photon latency was not measured. Present-to-display waiting time is not an input latency measurement. Raw captures remain local because they include process and environment details.

The later audio scheduling change was made after these benchmark runs. These tables are not fresh performance measurements of the audio release.

## Comparison with original VODKA

| Build | Matched-scene FPS | Matched-scene VRAM | Status |
| --- | --- | --- | --- |
| Original VODKA v0.7.0 | Pending | Pending | No controlled baseline |
| vodka-gtx1660 | Pending | Pending | Exploratory results above only |

To produce a valid comparison, use the same save, route, camera, driver, settings and warmed caches. Capture at least three runs per build. Report median real FPS, 1% low, display interval percentiles, memory usage and visible artifacts. Test the same 2x backend on both builds and include a generation-off baseline.

No claim of superior performance over upstream can currently be drawn from these samples.
