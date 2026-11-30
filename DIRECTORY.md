# Roblox AI Studio

Repo root: `/Users/test/lyta-workspace/roblox-ai-studio/`

## Layout

```
00-plan/        Target game + mechanics spec
01-places/      Place .rbxl + spawn/props ordering
02-scripts/     Luau modules (one concern per file)
03-assets/      (placeholder dir, no files yet)
04-testing/     Evidence logs + QA reports + captures
05-docs/        Mechanics signature + engine notes
SOUL.md         Project brief (this file is the crew's north star)
PLAN.md         Day schedule + kill criteria
DIRECTORY.md    This file
```

## Current State

- **Entry point**: `project.project.json` (Rojo manifest)
- **Core scripts**: `Phase_1_CoreLoop.lua`, `Phase_2_InteractController.lua`, `Phase_3_RespawnController.lua`
- **Design**: `DESIGN.md`, `SOUL.md`, `README.md`
- **Docs**: `04-testing/`, `05-docs/`

## Conventions

- Project manifest: `project.project.json` (for `rojo serve`)
- Script files: `02-scripts/Phase_<n>_<topic>.lua`
- QA logs: `04-testing/<phase>_<who>.md`
- All evidence paths are named, not paragraph prose.
