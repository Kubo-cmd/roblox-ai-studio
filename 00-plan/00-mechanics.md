# 00-mechanics.md — AI Roblox Game

## Core Loop (1 cycle)
```
00-mechanics.md — AI Roblox Game

## Core Loop (1 cycle)
```
Spawn → Explore terrain floor → Interact from water source → Hydration meter ticks → High score wave → Spawn

### Phase 1: Spawn
- Player spawns at shore/rest point, dry
- Camera fixed wide-angle, following player
- Game around: blue surface zone with waves, 4 walls, floor

### Phase 2: Explore
- Player moves via WASD / thumbstick
- Water surface visible with gentle waves (shader/particle)
- Drift-away boundary: if player leaves arena, auto-return to shore
- No enemies, no combat — pure "chill game" vibe

### Phase 3: Interact
- Player touches water surface → interact vertex activates
- Splash particle burst + hydration counter increments
- Hydration meter fills up (0 → 100%)
- No drag on interacting — instant, satisfying

### Phase 4: Score wave
- After 30s or 5 interacts, hydration counter awards "High score wave"
- Brief celebratory particle burst, small text popup
- Fresh 30s timer starts

### Phase 5: Respawn
- If player runs out of hydration (dry), respawn at shore
- Cold, no punishment — just restart

## Signature Behaviors
| Signature | What it is | Why it matters |
|---|---|---|
| Interact vertex | Touch water → splash + hydration tick | The core loop is interactable game |
| Hydration meter | Visible 0–100% counter | Gives progress, urgency, goal |
| 30s wave | Score wave every 30s | Clear, repeatable payoff |
| Shore respawn | Auto-return when dry | Zero-fail, chill vibe |

## Art Style
- Top-down 2.5D "chill game" aesthetic
- Blue palette, soft particles, gentle waves
- RthoPhysics for ragdoll on fall (secondary)

## Tech Stack
- Roblox Studio MCP for place structure
- Blender MCP for 3D assets (game, player character, shore)
- Luau for game logic (interact controller, hydration meter, respawn)
- RthoPhysics for ragdoll simulation
- Particles for wave/splash effects

## Kill Criteria
- If the game has no observable outward behavior (surface wave, interact vertex effect), the game is not the target game — stop and replan.
- If the Studio MCP cannot spawn/place in a headless run by end of Day 1 → re-scope to a 5-scene model + minimal Luau and escalate.
