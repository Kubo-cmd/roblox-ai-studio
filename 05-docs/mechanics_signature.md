# Mechanics Signature — Drink the Ocean
**Date:** November 29, 2026  
**Author:** Desk (Lead)  
**Status:** MVP-complete (verification pending)

---

## 🎯 Core Loop
```
SPAWN → EXPLORE → DRINK → HYDRATE → SCORE WAVE → RESPAWN
```
1. Player spawns at shore
2. Player explores ocean (soft bounds protect into water)
3. Player drinks from drinkable ocean vertex
4. Hydration counter increments 0→100
5. Score wave triggers at 30s
6. Player respawns at rest point

## 🔑 Signature Behaviors
| System | Implementation | Output |
|---|---|---|
| **Drinkable ocean** | DrinkVertex Part + Phase_2_DrinkController.lua | +1 hydration per touch |
| **Hydration counter** | HealthDisplay IntValue + main.lua display | 0→100 visible meter |
| **Soft bounds** | Boundary radius = 20 studs + auto-return | Player stays in ocean |
| **Splash particles** | ParticleEmitter on touch | Visual feedback on drink |
| **Camera** | Fixed wide-angle, locked to player | Always sees player |

## 🖼️ Place Structure
```
DrinkTheOcean.rbxl
├── ReplicatedStorage
│   └── RemoteEvents
│       ├── DrinkEvent (RemoteFunction)
│       └── RespawnEvent (RemoteEvent)
├── Workspace
│   ├── Ocean (Anchored, visual)
│   ├── Shore (Anchored, spawn)
│   ├── RestPoint (Anchored, respawn)
│   ├── DrinkVertex (Anchored, drinkable)
│   └── Scripts
│       ├── Main (Phase_1_CoreLoop.lua)
│       ├── DrinkController (Phase_2_DrinkController.lua)
│       └── RespawnController (Phase_3_RespawnController.lua)
└── StarterPlayer
    └── Scripts
        └── HealthDisplay (Phase_4_HealthDisplay.lua)
```

## 🚫 Known Issues (FIXED / VERIFIED)
| Issue | Status | Fix |
|---|---|---|
| **RemoteEvent lookup bug** (line 42) | ✅ FIXED | Changed `WaitForChild("ReplicatedStorage")` → `WaitForChild("RemoteEvents")` |
| **Stage 1 syntax** | ✅ VERIFIED | luac + luajit syntax check all 5 scripts |
| **Place.json consistency** | ✅ VERIFIED | Matches source structure |

## 🔜 Remaining Work
- [ ] Load in Roblox Studio and verify in-engine
- [ ] Run actual 30s tryout
- [ ] Capture frame + screen record
- [ ] Clean-room report
