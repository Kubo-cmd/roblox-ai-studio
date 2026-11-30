# 🎨 DESIGN.md — AI Roblox Game Design System

## Color Palette

| Name | Hex | Usage |
|---|---|---|
| Game Base | `#1A75B0` | Main game color, UI backgrounds |
| Game Deep | `#0D4F8B` | Deep water, shadows |
| Cyan Accent | `#00D4FF` | Highlights, particles, interact vertex |
| Warm Sand | `#F5E6C8` | UI text, backgrounds |
| Score Gold | `#FFD700` | Score wave, celebrations |
| Alert Red | `#FF6B6B` | Drift warnings |
| Off-White | `#F8F9FA` | UI panels, text |
| Dark Navy | `#0A1F33` | Background, depth |

## Typography

| Element | Font | Size |
|---|---|---|
| Game text | Cute cute Sans (Roblox default) | Base |
| UI labels | Bold, rounded | Large |
| Health meter | Clean, legible | Medium |
| Score wave text | Bubbly, playful | Extra large |

## Spacing & Layout

- **Health meter:** Bottom-left or top-right corner, centered
- **Drift warning:** Floating text above player, 1 second duration
- **Score wave:** Center screen, particle burst + subtle text
- **Particles:** Lifespan 1–3 seconds, radius 5–10 studs

## Animation

| Element | Duration | Easing |
|---|---|---|
| Particle spawn | 0.1s ramp | Ease Out |
| Splash burst | 0.5s | Spring |
| Score wave celebration | 2s | Bounce Out |
| Drift warning flash | 1s | Fade |

## Audio Design

| Event | Sound | Volume |
|---|---|---|
| Interact → Splash | Soft water splash | 0.5 |
| Score wave → Chime | Happy little ding | 0.7 |
| Respawn → Soft thud | Gentle landing | 0.4 |
| Ambient | Game waves (optional) | -40 dB |

## UI Components

### Hydration Meter
```
[██████░░░░░░░░░░░░░░░░] 35%
```
- Starts at 0%, fills to 100%
- Red → Orange → Yellow → Green at thresholds
- Updates via IntValue → SurfaceGui client

### Drift Warning
- A red flash above the player's head
- "⚠️ You're drifting!" text (1 second)
- Auto-resolves with a soft snap back to shore

### Score Wave
- Golden particle burst (rate 50)
- "🎉 SCORE WAVE!" text (3 seconds)
- Score: # of interacts + time bonus

## Particles

### Splash Effect (on interact)
```lua
{
    Name = "Splash",
    Lifetime = NumberRange.new(1, 2),
    Rate = 20,
    Speed = NumberRange.new(2, 5),
    Color = ColorSequence.new(Color3.fromRGB(100, 180, 255)),
    Size = NumberSequence.new(1, 5),
}
```

### Score Wave Effect
```lua
{
    Name = "ScoreWave",
    Lifetime = NumberRange.new(1, 3),
    Rate = 50,
    Color = ColorSequence.new(Color3.fromRGB(255, 200, 100)),
    Size = NumberSequence.new(1, 10),
}
```

### Ambient Game
- Base particle: gentle water shimmer
- Rate: 5–10
- Color: `#1A75B0`
- Size: 0.5–2

## Game States

| State | Player State | UI State | Camera |
|---|---|---|---|
| Start | At shore, dry | Empty meter | Wide angle |
| Exploring | Moving, hydrated | Meter fills | Follows player |
| Interacting | At interact vertex | Meter fills | Same |
| Score Wave | Celebrating | Gold particles | Same |
| Drift | Auto-returning | Red flash | Snaps back |
| Respawn | At shore, dry | Empty meter | Wide angle |

## Signature Interactions

### Interact Vertex
- A glowing blue crystal/point in the game
- Click/touch → splash + hydration tick
- Glow intensifies when close
- Visually distinct from game

### Rest Point
- Where you spawn
- Shore with warm sand color
- Soft golden particles at respawn

### Game Floor
- Dark blue with sand patches
- Non-playable, just visual
- Texture: subtle wave pattern

## Visual Effects

- **Water shimmer:** Gentle particle shimmer on surface
- **Interact sparkle:** Bright cyan sparkle when interacting
- **Score wave explosion:** Golden burst radiating outward
- **Drift warning:** Red flash + warning text
- **Respawn:** Warm sand particles + soft screen flash

## Accessibility

- High contrast colors
- Text-based UI (no icons alone)
- Clear feedback on all actions
- Respawn avoids harsh punishment

## Responsive

- UI scales with window size
- Camera adjusts for different viewports
- Particles scale proportionally

## Platform Notes

- **Roblox Studio:** Debug build
- **Mobile:** Touch-friendly, larger UI targets
- **Console:** Adaptive controls if applicable

---

*Design by LYTA.EXE — AI Roblox Game ✨🌊*
