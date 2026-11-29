# 01-places/01-arena.md — Drink the Ocean Arena

## Place Structure (Roblox Studio)
```
DrinkTheOcean
├── Workspace
│   ├── Terrain (optional, flat plane for ocean floor)
│   ├── Ocean (Part — transparent blue, with Wave shader)
│   ├── Shore (Part — sand color, slightly raised)
│   ├── RestPoint (Part — spawn marker, dry zone)
│   └── DrinkVertex (Part — the water surface you touch to drink)
├── Lighting
│   ├── Ambient (soft blue)
│   ├── Directional (sun, warm for contrast)
│   └── Sky (cloudy day)
├── Sparks
│   ├── SurfaceWave (ParticleEffect — ocean surface animation)
│   ├── SplashEffect (ParticleEffect — drink vertex splash)
│   ├── ScoreWaveParticles (ParticleEffect — celebration burst)
│   └── ScaleDecal (decals for score popups)
├── Sound
│   └── OceanAmbience (SoundSource — ambient wave audio)
├── Scripts
│   ├── main.lua (drink controller + hydration meter)
│   ├── drinkController.lua (core loop logic)
│   └── respawnController.lua (shore respawn)
├── ReplicatedStorage
│   ├── ReplicatedStorage
│   │   ├── RemoteEvents
│   │   │   ├── DrinkEvent (RemoteFunction)
│   │   │   └── RespawnEvent (RemoteEvent)
│   │   ├── RemoteFunctions
│   │   │   ├── GetHealthEvent (RemoteFunction)
│   │   │   └── SetHealthEvent (RemoteFunction)
│   │   └── Tools
│   │       └── DrinkTool (Tool — the player's drink vertex)
│   └── Scripts
│       └── main.lua (client-side hydration display)
└── StarterPlayers
    └── StarterCharacter
        └── Humanoid (walk speed 16, jump 0)
```

## Walkable Arena
- Circular arena, radius ~20 studs
- Shore at center (rest point, dry zone)
- Ocean floor extends to ~15 studs radius
- Water surface at y=0, ocean floor at y=-2
- No walls — open arena, players can drift out and auto-return

## Boundaries
- When character moves beyond 18 studs from RestPoint, teleportation gel / auto-return triggers
- Safe respawn is cheap: drink at shore to reset hydration

## Quality of Life
- No enemies, no combat, no drag
- Particles/music for ambient atmosphere
- Score waves every 30s with clear visual feedback

## Verification Checklist (Studio MCP)
- [ ] Place loads in Studio without errors
- [ ] Ocean Part renders with wave animation
- [ ] Shore Part is walkable
- [ ] RestPoint Part spawns player there
- [ ] DrinkVertex Part triggers hydration on touch
- [ ] Hydration meter increments +1/30s per drink
- [ ] Score wave fires at 30s+ with particles
- [ ] Dry player auto-respawns at shore
