# 01-places/01-arena.md — AI Roblox Game Arena

## Place Structure (Roblox Studio)
```
01-places/01-arena.md — AI Roblox Game Arena

## Place Structure (Roblox Studio)
```
RobotGames
├── Workspace
│   ├── Terrain (optional, flat plane for game floor)
│   ├── Game (Part — transparent blue, with Wave shader)
│   ├── Shore (Part — sand color, slightly raised)
│   ├── RestPoint (Part — spawn marker, dry zone)
│   └── InteractVertex (Part — the water surface you touch to interact)
├── Lighting
│   ├── Ambient (soft blue)
│   ├── Directional (sun, warm for contrast)
│   └── Sky (cloudy day)
├── Sparks
│   ├── SurfaceWave (ParticleEffect — game surface animation)
│   ├── SplashEffect (ParticleEffect — interact vertex splash)
│   ├── ScoreWaveParticles (ParticleEffect — celebration burst)
│   └── ScaleDecal (decals for score popups)
├── Sound
│   └── GameAmbience (SoundSource — ambient wave audio)
├── Scripts
│   ├── main.lua (interact controller + hydration meter)
│   ├── interactController.lua (core loop logic)
│   └── respawnController.lua (shore respawn)
├── ReplicatedStorage
│   ├── ReplicatedStorage
│   │   ├── RemoteEvents
│   │   │   ├── InteractEvent (RemoteFunction)
│   │   │   └── RespawnEvent (RemoteEvent)
│   │   ├── RemoteFunctions
│   │   │   ├── GetHealthEvent (RemoteFunction)
│   │   │   └── SetHealthEvent (RemoteFunction)
│   │   └── Tools
│   │       └── InteractTool (Tool — the player's interact vertex)
│   └── Scripts
│       └── main.lua (client-side hydration display)
└── StarterPlayers
    └── StarterCharacter
        └── Humanoid (walk speed 16, jump 0)
```

## Walkable Arena
- Circular arena, radius ~20 studs
- Shore at center (rest point, dry zone)
- Game floor extends to ~15 studs radius
- Water surface at y=0, game floor at y=-2
- No walls — open arena, players can drift out and auto-return

## Boundaries
- When character moves beyond 18 studs from RestPoint, teleportation gel / auto-return triggers
- Safe respawn is cheap: interact at shore to reset hydration

## Quality of Life
- No enemies, no combat, no drag
- Particles/music for ambient atmosphere
- Score waves every 30s with clear visual feedback

## Verification Checklist (Studio MCP)
- [ ] Place loads in Studio without errors
- [ ] Game Part renders with wave animation
- [ ] Shore Part is walkable
- [ ] RestPoint Part spawns player there
- [ ] InteractVertex Part triggers hydration on touch
- [ ] Hydration meter increments +1/30s per interact
- [ ] Score wave fires at 30s+ with particles
- [ ] Dry player auto-respawns at shore
