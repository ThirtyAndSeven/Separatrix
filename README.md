# Separatrix

A native QML wallpaper for KDE Plasma 6 featuring procedural geometric patterns. Pure QML + JavaScript, no C++ compilation required.

## Features

- **6 pattern types**: Truchet tiles, Stripes, Dots, Rings, Triangles, Waves
- **4-color palette** with custom color pickers
- **OLED mode** — true black (`#000000`) background for OLED displays
- **Animated** — smooth animations with configurable speed and FPS
- **Battery aware** — optionally pauses animation on battery power
- **Seeded randomization** — shareable, reproducible patterns
- **GPU-accelerated** — uses `QtQuick.Shapes` for efficient vector rendering

## Requirements

- KDE Plasma 6
- Qt 6.5+ (QtQuick.Shapes)

## Installation

```bash
./install.sh
systemctl --user restart plasma-plasmashell
```

Then right-click the desktop → **Configure Desktop and Wallpaper** → select **Separatrix** as the wallpaper type.

### Using kpackagetool6 (alternative)

```bash
kpackagetool6 -t Plasma/Wallpaper -i package
systemctl --user restart plasma-plasmashell
```

## Uninstall

```bash
./install.sh remove
systemctl --user restart plasma-plasmashell
```

## Patterns

| Pattern | Description |
|---------|-------------|
| **Truchet** | Classic Truchet tiles with quarter-circle arcs, randomly oriented per cell |
| **Stripes** | Angled stripes with animated offset |
| **Dots** | Grid of pulsing dots with per-cell color variation |
| **Rings** | Concentric circles expanding from center |
| **Triangles** | Triangular mesh tiling with color cycling |
| **Waves** | Layered sinusoidal wave lines |

## Configuration

All settings are available in the Plasma wallpaper settings panel:

- **Pattern** — choose from 6 pattern types
- **Colors** — 4-color palette + background color
- **OLED mode** — forces true black background (`#000000`)
- **Cell size** — pattern scale (10–200 px)
- **Line width** — stroke thickness for line-based patterns
- **Angle** — rotation for stripes (0–360°)
- **Density** — element count / complexity
- **Seed** — random seed for reproducible patterns
- **Animation** — enable/disable, speed (0.1–5x), FPS (5–60)
- **Battery** — pause animation when on battery power

## Project Structure

```
separatrix/
├── package/
│   ├── metadata.json              # Plasma package descriptor
    └── contents/
        ├── config/
        │   └── main.xml           # KConfigXT settings schema
        ├── code/
        │   └── patterns.js        # Shared pattern utilities
        └── ui/
            ├── main.qml           # Wallpaper entry point
            ├── config.qml         # Settings UI
            └── patterns/
                ├── PatternBase.qml   # Shared rendering infrastructure
                ├── Stripes.qml
                ├── Dots.qml
                ├── Rings.qml
                ├── Triangles.qml
                ├── Waves.qml
                └── Truchet.qml
├── install.sh
├── preview.qml                    # Standalone preview window
└── README.md
```

## Design Notes

- **Rendering**: Uses `QtQuick.Shapes` with a fixed pool of 4 `ShapePath` elements (one per color). Path data is accumulated as SVG strings and flushed each frame — no dynamic QML object creation.
- **Animation**: Driven by a `Timer` at the configured FPS (default 30). Only updates path data strings, not scene graph structure.
- **OLED mode**: When enabled, the background is pure `#000000`, allowing OLED displays to fully power off pixels.
- **Battery awareness**: Monitors `powermanagement` dataengine and pauses animation when on battery (configurable).

## License

MIT
