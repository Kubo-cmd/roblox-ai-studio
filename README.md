# AI Roblox Game Studio

## What it is

A collection of tools and scripts for building Roblox games with AI assistance — using language models to generate, debug, and manage Roblox place files, scripts, and assets. A 3-phase build pipeline with a single shared state and modular architecture:

- **Phase 1**: Core loop (spawn → explore → interact → respawn)
- **Phase 2**: Interactive elements (interact vertex, hydration updates)
- **Phase 3**: Auto-respawn when out of health

## Quick Start

### Prerequisites
- Roblox Studio installed
- Rojo (global npm package)
- This repo cloned or accessible

### Run locally with Rojo
```bash
# Start the server (from repo root)
rojo serve

# In Roblox Studio:
# 1. Open the place file (place.rbxl) 
# 2. Or load via Rojo connection
```

### Build / publish
```bash
# Compile place to .rbxl
rojo build -o place.rbxl

# For production builds
rojo build -o place.rbxl -c BuildConfig
```

## File Structure
```00-plan/          Spec + target game concept
01-places/        Place .rbxl + spawn/props ordering
02-scripts/       Luau modules (one concern per file)
  ├── Phase_1_CoreLoop.lua   Core loop: spawn, interact, respawn
  ├── Phase_2_InteractController.lua  Interact interaction + hydration
  └── Phase_3_RespawnController.lua  Auto-respawn handler
03-assets/        (placeholder dir)
04-testing/       QA logs + evidence files
05-docs/          Mechanics signature + engine notes
SOUL.md           World description & design brief
PLAN.md           Day schedule + kill criteria
DIRECTORY.md      This file
README.md         Build instructions + architecture
```

## Architecture
- **Single shared state** via `ReplicatedStorage:WaitForChild("HealthDisplay")` IntValue
- **Remote events**: `InteractEvent` and `RespawnEvent` in `RemoteEvents` folder
- **Three-phase separation**: Each phase is a single Lua module with one responsibility
- **Hydration display**: Client-side IntValue synced from server/single state

## How to Play
1. Sit in the game (InteractVertex)
2. Hold A/D or W/S to move
3. Interact from the water surface to restore hydration
4. If you reach 0 hydration, auto-respawn at the shore
5. Wave frequency increases as your hydration approaches 100

## QA Log Location
Testing evidence lives in `04-testing/` with phase-by-phase logs.
