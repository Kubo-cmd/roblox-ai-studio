# 🤖 AI Roblox Studio

Repo root: `/Users/test/lyta-workspace/roblox-ai-studio/`

## Layout

```
.
├── README.md          Build instructions + quick start
├── CONTRIBUTING.md    Workflow + contribution standards
├── DESIGN.md          Design system + UI components
├── SOUL.md            Project brief (this file)
├── PLAN.md            Day schedule + kill criteria
├── DIRECTORY.md       This file
├── .gitignore         Git ignore rules (Node/JS)
├── start-local-ai.sh  Launcher for Ollama + local AI hub
└── 03-assets/         Roblox Studio template + place files
    └── (project.project.json)  Rojo manifest
```

## Current State

- **Entry point**: `03-assets/` (Roblox Studio template + Rojo manifest)
- **Docs**: `README.md`, `CONTRIBUTING.md`, `DESIGN.md`, `SOUL.md`, `PLAN.md`
- **Config**: `.gitignore`, `.ollama-model`

## Conventions

- Model config: `.ollama-model` (one model per repo)
- Launcher: `start-local-ai.sh` (Ollama + local AI hub)
- Place files: `03-assets/` (Rojo manifest)
