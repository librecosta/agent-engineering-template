# Creative Computing

A graphical application, game, creative website, simulation, media-processing tool, or GPU/WASM experiment. One possible organization is:

```text
project/
├── src/
│   ├── engine/
│   ├── scenes/
│   ├── shaders/
│   ├── simulation/
│   └── audio/
├── experiments/      # When maintained experiments have lasting value
├── AGENTS.md
└── .agents/
```

## Architecture Focus

- Describe the actual rendering or processing pipeline, simulation model, and platform boundaries.
- Identify time sources and relationships between simulation, rendering, input, and audio when present.
- Identify owners of textures, buffers, geometry, media, workers, and WASM memory, including initialization, reuse, and disposal.
- Describe shader interfaces, data layouts, state transitions, or processing stages where they are important to understanding the system.
- Share stable engine capabilities across scenes or levels when their semantics are common. Keep distinct artistic and gameplay behavior with the appropriate feature.

## Design Context

Describe the intended visual or auditory experience: composition, lighting, material language, color, motion, sound, pacing, and spatial or narrative expression where relevant. Point to actual scene specifications, references, shaders, assets, or audio systems instead of prescribing a universal aesthetic.

For example, a procedural game can separate the shared simulation and audio timeline from each level's artistic direction; an interactive graphics experiment can document the visual intent alongside the algorithm it explores.

## Contracts and Verification

A stable shader interface, worker protocol, supported runtime, deterministic simulation assumption, or measured resource budget may justify a contract. A project deliberately targeting one graphics API does not need speculative fallback renderers.

Use applicable compilation, shader validation, algorithm tests, reference inputs, reproducible experiments, and runtime review. Where performance matters, compare frame times, memory, draw calls, initialization cost, data transfer, or processing throughput under comparable conditions. Preserve measurements or experiment parameters when they have lasting value.

A successful build does not establish visual quality or runtime performance. Use actual execution and measurement for those properties.
