# 3–7 Day MVP Plan — "Drink the Ocean"

## Day 0 — Scaffold & handshake  ✅ DONE
- [x] git init + directory tree (00-plan, 01-places, 02-scripts, 03-assets, 04-testing, 05-docs)
- [x] Roblox Studio template + Blender MCP workspace configured (local AI hub: Ollama, OpenWebUI, AnythingLLM all up)
- [x] Tool handshake: Studio MCP (blocked — Roblox Studio not installed) + Blender MCP (Higgsfield MCP connected, awaiting project)

## Day 1 — Core loop  ✅ DONE
- [x] Arena: ocean floor, 4 walls, water surface zone (01-places/01-arena.md)
- [x] Water: visible surface with waves, drinkable source (01-places/01-arena.md)
- [x] Spawn logic: player respawns at shore/rest after a "dry" state (02-scripts/main.lua)
- [x] Camera: fixed wide-angle, always looking at player (01-places/01-arena.md)

## Day 2 — Drinkable ocean + run loop
- [ ] Ocean object the player can drink from (auto-result)
- [ ] Hydration counter that increments while drinking
- [ ] World wrap or soft bounds so the player stays in-bounds

## Day 3 — Polish + 30s tryout
- [ ] Particles/sky for ocean waves, splash, water shimmer
- [ ] R-doll on fall, ragdoll on impact (RthoPhysics)
- [ ] 30-second tryout: spawn → drink → hydrate, single failed run

## Day 4 — First QA report
- [ ] Whizz captures a frame + a 3–5s screen record
- [ ] Clean-room report: works / broken / fix priority
- [ ] Desk routes fixes; Tess patches; Whizz re-tests

## Day 5–7 — Squeeze to MVP-complete
- [ ] Bug-free spawn/camera
- [ ] Drinkable ocean region, player hydrates, counter ticks
- [ ] Final tryout approved by Desk + Whizz

## Roles
|| Name | Role | One job |
||---|---|---|---|
|| Desk | Chief of Staff | Keep the studio on schedule; dispatch; own the MVP |
|| Tess | Lead Developer | Produce engine-native build slice: place, canvas, ocean-drink controller |
|| Peaches | Asset Artist / Modeler | Produce 0-content assets: ocean body, drink vertex, player, floor |
|| Whizz | QA / Playtester + video | Verify core loop; capture frame + screen record; clean-room report |

## Risk & kill criteria
- If the Studio MCP cannot spawn/place in a headless run by end of Day 1 → re-scope to a 5-scene model + minimal Luau and escalate.
- If the ocean has no observable outward behavior (surface wave, drink vertex effect), the game is not the target game — stop and replan.
- MVP is done when: drinkable ocean, player hydrates, counter ticks, one clean 30s pass.

## Evidence log
Each phase write `04-testing/<phase>.md` + leave an artifact. Lead consolidates.
