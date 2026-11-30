# 🤝 Contributing to AI Roblox Game

Thanks for your interest in improving AI Roblox Game! This document covers the basics for contributors.

---

## 📋 Project Overview

**AI Roblox Game** is a minimal Roblox experience built with Luau and Rojo. The player spawns at a shore, explores an infinite game floor, and interacts from a water source to hydrate. Every 30 seconds, a score wave celebrates progress, then the player respawns at the shore.

---

## 🏗️ Project Structure

```
roblox-ai-studio/
├── project.json                  # Main Rojo manifest (entry point)
├── 02-scripts/
│   ├── Phase_1_CoreLoop.lua      # Main controller: spawn, interact, timer, drift
│   ├── Phase_2_InteractController.lua # Interact vertex interaction + hydration
│   └── Phase_3_RespawnController.lua # Shore respawn logic
├── 01-places/
│   └── 01-arena.md               # Arena specification
├── 00-plan/
│   └── 00-mechanics.md           # Full mechanics doc
├── 04-testing/
│   └── 30s_tryout.md             # First QA tryout
├── 05-docs/
│   └── mechanics_signature.md    # Signature behavior doc
├── DESIGN.md                     # Design system (colors, UI, audio)
├── SOUL.md                       # Vibe & aesthetic guide
├── README.md                     # This file
└── .gitignore
```

---

## 🚀 Development Setup

### 1. Install Rojo

```bash
# macOS (Homebrew)
brew install rojo-rbx/rojo/rojo

# Or via npm
npm install -g rojo
```

### 2. Clone the repo

```bash
git clone https://github.com/Kubo-cmd/roblox-ai-studio
cd roblox-ai-studio
```

### 3. Build the place

```bash
# Build the place file
rojo build -o RobotGames.rbxlx

# Open in Roblox Studio
# File → Open → RobotGames.rbxlx

# Start the Rojo server for live editing
rojo serve
```

---

## 📝 Coding Standards

### Lua Style

- Use 2-space indentation
- Use `--[[\n comment \n]]\n` for block comments
- Use `-- comment` for single-line comments
- Name local variables with camelCase
- Name functions with PascalCase

### Example

```lua
-- Good
local function onInteract(vertex, player)
    local now = tick()
    if now - state.lastTouch < CONFIG.interactCooldown then
        return
    end
    state.lastTouch = now
    state.health = math.min(state.health + state.interactAmount, state.maxHydration)
end

-- Bad
local function onInteract(vertex, player)
  if tick() - state.lastTouch < CONFIG.interactCooldown then return end
  state.lastTouch = tick()
  state.health += state.interactAmount
end
```

### Script Organization

Each phase should be a separate script:

- `Phase_1_CoreLoop.lua` — Main controller (spawn, timer, drift)
- `Phase_2_InteractController.lua` — Interact vertex interaction
- `Phase_3_RespawnController.lua` — Shore respawn logic

---

## 🔄 Running Locally

### Live Edit Mode

```bash
rojo serve
```

This starts a server on `localhost:54321`. Roblox Studio will automatically sync changes.

### Build Mode

```bash
rojo build -o RobotGames.rbxlx
```

This creates a place file you can double-click to open in Roblox Studio.

---

## 🧪 Testing

### Manual Testing Steps

1. Build: `rojo build -o RobotGames.rbxlx`
2. Open in Roblox Studio
3. Play mode → watch hydration meter
4. Touch `InteractVertex` to interact
5. Wait 30s for score wave
6. Try drifting beyond 20 studs

### What to Test

- [ ] Player spawns at shore (dry)
- [ ] Hydration meter fills when interacting
- [ ] Score wave fires at 30s
- [ ] Player respawns when dry
- [ ] Drift auto-return works
- [ ] No console errors on load

---

## 📐 Design Guidelines

### Colors

| Name | Hex | Usage |
|------|-----|-------|
| Game Base | `#1A75B0` | Main game, UI backgrounds |
| Cyan Accent | `#00D4FF` | Highlights, particles |
| Warm Sand | `#F5E6C8` | UI text, backgrounds |
| Score Gold | `#FFD700` | Score wave celebrations |

### UI Components

- **Hydration Meter** — Bottom-center, bar 0–100%
- **Drift Warning** — Red flash above player, 1s
- **Score Wave** — Golden particle burst + text

See `DESIGN.md` for full specs.

---

## 🐛 Bug Reports

When reporting a bug, please include:

1. Roblox Studio version
2. Steps to reproduce
3. Expected behavior
4. Actual behavior
5. Console errors (if any)

---

## 💡 Feature Requests

Feature requests are welcome! Please:

1. Check existing issues first
2. Describe the use case
3. Explain how it fits the "chill game" vibe
4. Provide mockups if possible

---

## 🔒 Security

- Never commit secrets, API keys, or sensitive data
- Review the `.gitignore` before committing
- Use `git add -p` to review changes before committing

---

## 📜 License

MIT — Do whatever you want with this code. ✨

---

*Built by Kubo-cmd with AI assistance and 🐱 love ✨*
