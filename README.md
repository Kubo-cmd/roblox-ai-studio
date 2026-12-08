# 🤖 AI Roblox Studio

**Open-source AI Roblox Studio** — a toolkit for building Roblox games with AI assistance.

This repository contains the complete guide, scripts, and configuration to help you use AI (local models like Qwen, Llama, or any Ollama-compatible LLM) to generate, debug, and manage Roblox place files, scripts, and assets.

## What it is

A collection of tools and scripts for building Roblox games with AI assistance — using language models to generate, debug, and manage Roblox place files, scripts, and assets. A 3-phase build pipeline with a single shared state and modular architecture:

- **Phase 1**: Core loop (spawn → explore → interact)
- **Phase 2**: Interactive elements
- **Phase 3**: Auto-return when out of health

## Live example: Drink the Ocean

This folder is the showcase; the working game lives in
[`../game-testing/Drink_the_Ocean/`](../game-testing/Drink_the_Ocean). The tour:

1. **Mechanics brief (AI-written plan)** — [00-mechanics.md](../game-testing/Drink_the_Ocean/00-plan/00-mechanics.md): core loop, hydration and respawn rules.
2. **Place design** — [01-arena.md](../game-testing/Drink_the_Ocean/01-places/01-arena.md): the arena layout the AI drafted.
3. **Luau scripts** — exhibit copies in [02-scripts/](02-scripts/) here, generated phase by phase.
4. **Built place** — `../drink-the-ocean/build/DrinkTheOcean.rbxlx` (tracked build artifact).
5. **Tryout test** — [30s_tryout.md](../game-testing/Drink_the_Ocean/04-testing/30s_tryout.md): how the build is play-tested.

Mechanics signature: [mechanics_signature.md](../game-testing/Drink_the_Ocean/05-docs/mechanics_signature.md).

## Quick Start

### Prerequisites
- Roblox Studio installed
- Rojo (global npm package)
- Ollama (for local AI models)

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

## Directory Structure

```ai-roblox-studio/
├── 03-assets/        Roblox Studio template + place files
├── README.md         Build instructions + architecture
├── CONTRIBUTING.md   Workflow + contribution standards
├── DESIGN.md         Design system + UI components
├── SOUL.md           Project brief
├── PLAN.md           Day schedule + kill criteria
├── DIRECTORY.md      This file
├── .gitignore        Git ignore rules
└── .ollama-model     Model config
```

## Architecture

- **Single shared state** via `ReplicatedStorage:WaitForChild("HealthDisplay")` IntValue
- **Remote events** in `RemoteEvents` folder
- **Three-phase separation**: Each phase is a single Lua module with one responsibility

## AI Integration

This repo uses Ollama (local LLMs) to generate Roblox code. Create a `.ollama-model` file to specify which model to use:

```bash
# Default model
ollama pull qwen2.5-coder:7b
```

Or set a different model per task. See `CONTRIBUTING.md` for the full workflow.

## License

MIT — Do whatever you want with this code. ✨
