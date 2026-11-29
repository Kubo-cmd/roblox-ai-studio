# Roblox AI Studio

Repo root: `/Users/test/lyta-workspace/roblox-ai-studio/`

## Layout
```
00-plan/        Target game + mechanics spec
01-places/      Place .rbxl + spawn/props ordering
02-scripts/     Luau modules (one concern per file)
03-assets/      Meshes/materials/textures/sounds (Blender exports)
04-testing/     Evidence logs + QA reports + captures
05-docs/        Mechanics signature + engine notes
SOUL.md         Project brief (this file is the crew's north star)
PLAN.md         Day schedule + kill criteria
DIRECTORY.md    This file
```

## Conventions
- Script files: `02-scripts/Phase_<n>_<topic>.lua`
- Asset files: `03-assets/<kind>__<name>.<ext>`
- QA logs: `04-testing/<phase>_<who>.md`
- All evidence paths are named, not paragraph prose.
