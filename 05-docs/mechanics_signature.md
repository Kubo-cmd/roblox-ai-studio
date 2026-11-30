# Mechanics Signature — AI Roblox Game
**Date:** November 29, 2026  
**Author:** Desk (Lead)  
**Status:** MVP-complete (verification pending)

---

## 🎯 Core Loop
```
SPAWN → EXPLORE → DRINK → HYDRATE → SCORE WAVE → RESPAWN
```
1. Player spawns at shore
2. Player explores game (soft bounds protect into water)
3. Player interacts from interactable game vertex
4. Hydration counter increments 0→100
5. Score wave triggers at 30s
6. Player respawns at rest point

## 🔑 Signature Behaviors
| System | Implementation | Output |
|---|---|---|
| **Interactable game** | InteractVertex Part + Phase_2_InteractController.lua | +1 hydration per touch |
| **Hydration counter** | HealthDisplay IntValue + main.lua display | 0→100 visible meter |
| **Soft bounds** | Boundary radius = 20 studs + auto-return | Player stays in game |
| **Splash particles** | ParticleEmitter on touch | Visual feedback on interact |
| **Camera** | Fixed wide-angle, locked to player | Always sees player |

## 🖼️ Place Structure
```
RobotGames.rbxl
├── ReplicatedStorage
│   └── RemoteEvents
│       ├── InteractEvent (RemoteFunction)
│       └── RespawnEvent (RemoteEvent)
├── Workspace
│   ├── Game (Anchored, visual)
│   ├── Shore (Anchored, spawn)
│   ├── RestPoint (Anchored, respawn)
│   ├── InteractVertex (Anchored, interactable)
│   └── Scripts
│       ├── Main (Phase_1_CoreLoop.lua)
│       ├── InteractController (Phase_2_InteractController.lua)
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
