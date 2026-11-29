# DRINK THE OCEAN — Roblox Game

## What it is
An explorable ocean world where players swim, drink from the water, and track hydration. A 3-phase build:
- **Phase 1**: Core loop (spawn → explore → drink → respawn + score waves)
- **Phase 2**: Drink vertex interaction + hydration updates
- **Phase 3**: Auto-respawn when out of water

## Quick Start

### Prerequisites
- Roblox Studio installed
- Rojo (global npm package)
- This repo cloned or accessible

### Run locally with Rojo
```bash
# Install Rojo (if not installed)
npm i -g rojo

# Start the server (from repo root)
rojo serve

# In Roblox Studio:
# 1. Open the place file (drink_the_ocean.rbxl) 
# 2. Or load via Rojo connection
```

### Build / publish
```bash
# Compile place to .rbxl
rojo build -o drink_the_ocean.rbxl

# For production builds
rojo build -o drink_the_ocean.rbxl -c BuildConfig
```

## File Structure
```
00-plan/          Spec + target game concept
01-places/        Place .rbxl + spawn/props ordering
02-scripts/       Luau modules (one concern per file)
  ├── Phase_1_CoreLoop.lua   Core loop: spawn, drink, respawn
  ├── Phase_2_DrinkController.lua  Drink interaction + hydration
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
- **Remote events**: `DrinkEvent` and `RespawnEvent` in `RemoteEvents` folder
- **Three-phase separation**: Each phase is a single Lua module with one responsibility
- **Hydration display**: Client-side IntValue synced from server/single state

## How to Play
1. Sit in the ocean (DrinkVertex)
2. Hold A/D or W/S to move
3. Drink from the water surface to restore hydration
4. If you reach 0 hydration, auto-respawn at the shore
5. Wave frequency increases as your hydration approaches 100

##-QA Log Location
Testing evidence lives in `04-testing/` with phase-by-phase logs.
