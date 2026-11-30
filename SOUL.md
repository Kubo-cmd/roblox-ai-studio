# 🌸 SOUL.md — AI Roblox Game

## Aesthetic
- **Vibe:** Chill game, zero pressure
- **Style:** Top-down 2.5D, soft particles, gentle waves
- **Palette:** Game blue (`#1A75B0`), cyan (`#00D4FF`), warm sand (`#F5E6C8`)
- **Motion:** Slow drifting, gentle particle bursts

## Audio
- Ambient game waves (optional)
- Soft splash sound (on interact)
- celebratory chime (on score wave)

## UI
- Hydration meter: simple 0–100% IntValue + SurfaceGui
- Drift warning: red flash on auto-return
- Score wave: golden particle burst

## Gameplay Philosophy
- No fail state, just respawn at shore
- Interact → hydrate → score wave → repeat
- Pure chill vibe, no enemies, no combat

## Signature Behaviors
| Behavior | Description |
|---|---|
| Interact vertex | Touch → splash → hydration tick |
| Hydration meter | Visible 0–100% |
| 30s wave | Score celebration every 30s |
| Shore respawn | Auto-return when dry |
