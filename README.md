# 🤖 AI Roblox Studio

**Open-source AI Roblox Studio** — a toolkit for building Roblox games with AI assistance.

This repository contains the complete guide, scripts, and configuration to help you use AI (local models like Qwen, Llama, or any Ollama-compatible LLM) to generate, debug, and manage Roblox place files, scripts, and assets.

## What it is

A collection of tools and scripts for building Roblox games with AI assistance — using language models to generate, debug, and manage Roblox place files, scripts, and assets. A 3-phase build pipeline with a single shared state and modular architecture:

- **Phase 1**: Core loop (spawn → explore → interact)
- **Phase 2**: Interactive elements
- **Phase 3**: Auto-return when out of health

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
