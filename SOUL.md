# 🌸 SOUL.md — Drink the Ocean

## Aesthetic
- **Vibe:** Chill ocean, zero pressure
- **Style:** Top-down 2.5D, soft particles, gentle waves
- **Palette:** Ocean blue (`#1A75B0`), cyan (`#00D4FF`), warm sand (`#F5E6C8`)
- **Motion:** Slow drifting, gentle particle bursts

## Audio
- Ambient ocean waves (optional)
- Soft splash sound (on drink)
- celebratory chime (on score wave)

## UI
- Hydration meter: simple 0–100% IntValue + SurfaceGui
- Drift warning: red flash on auto-return
- Score wave: golden particle burst

## Gameplay Philosophy
- No fail state, just respawn at shore
- Drink → hydrate → score wave → repeat
- Pure chill vibe, no enemies, no combat

## Signature Behaviors
| Behavior | Description |
|---|---|
| Drink vertex | Touch → splash → hydration tick |
| Hydration meter | Visible 0–100% |
| 30s wave | Score celebration every 30s |
| Shore respawn | Auto-return when dry |
