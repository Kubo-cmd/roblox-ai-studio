# 00-mechanics.md — Drink the Ocean

## Core Loop (1 cycle)
```
Spawn → Explore ocean floor → Drink from ocean source → Hydration meter ticks → High score wave → Spawn
```

### Phase 1: Spawn
- Player spawns at shore/rest point, dry
- Camera fixed wide-angle, following player
- Ocean around: blue surface zone with waves, 4 walls, floor

### Phase 2: Explore
- Player moves via WASD / thumbstick
- Water surface visible with gentle waves (shader/particle)
- Drift-away boundary: if player leaves arena, auto-return to shore
- No enemies, no combat — pure "chill ocean" vibe

### Phase 3: Drink
- Player touches water surface → drink vertex activates
- Splash particle burst + hydration counter increments
- Hydration meter fills up (0 → 100%)
- No drag on drinking — instant, satisfying

### Phase 4: Score wave
- After 30s or 5 drinks, hydration counter awards "High score wave"
- Brief celebratory particle burst, small text popup
- Fresh 30s timer starts

### Phase 5: Respawn
- If player runs out of hydration (dry), respawn at shore
- Cold, no punishment — just restart

## Signature Behaviors
| Signature | What it is | Why it matters |
|---|---|---|
| Drink vertex | Touch water → splash + hydration tick | The core loop is drinkable ocean |
| Hydration meter | Visible 0–100% counter | Gives progress, urgency, goal |
| 30s wave | Score wave every 30s | Clear, repeatable payoff |
| Shore respawn | Auto-return when dry | Zero-fail, chill vibe |

## Art Style
- Top-down 2.5D "chill ocean" aesthetic
- Blue palette, soft particles, gentle waves
- RthoPhysics for ragdoll on fall (secondary)

## Tech Stack
- Roblox Studio MCP for place structure
- Blender MCP for 3D assets (ocean, player character, shore)
- Luau for game logic (drink controller, hydration meter, respawn)
- RthoPhysics for ragdoll simulation
- Particles for wave/splash effects

## Kill Criteria
- If the ocean has no observable outward behavior (surface wave, drink vertex effect), the game is not the target game — stop and replan.
- If the Studio MCP cannot spawn/place in a headless run by end of Day 1 → re-scope to a 5-scene model + minimal Luau and escalate.
