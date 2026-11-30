# 🎨 DESIGN.md — AI Roblox Studio Design System

## Tool Overview
**AI Roblox Studio** is a toolkit for building Roblox games with AI assistance. The design system covers the interface, workflow, and architecture for using local LLMs to generate, debug, and manage Roblox place files, scripts, and assets.

## Color Palette
| Name | Hex | Usage |
|---|---|---|
| Accent | `#1A75B0` | Main tool color, UI backgrounds |
| Accent Deep | `#0D4F8B` | Deep shadows, secondary elements |
| Cyan | `#00D4FF` | Highlights, interactive states |
| Amber | `#F8F9FA` | UI text, backgrounds |
| Golden | `#FFD700` | Score highlights, celebrations |
| Alert | `#FF6B6B` | Error states |
| Off-White | `#F8F9FA` | UI panels, text |
| Dark Navy | `#0A1F33` | Background, depth |

## Typography
| Element | Font | Size |
|---|---|---|
| Headings | Bold, rounded | Large |
| Body text | Clean, legible | Medium |
| Code blocks | Monospace | Medium |
| UI labels | Bold, rounded | Large |

## Spacing & Layout
- **Code blocks:** Full-width, syntax highlighted
- **Sections:** Clear 16px spacing between blocks
- **UI panels:** Rounded corners (8px), subtle shadows
- **Interactive elements:** Amber/cyan active states

## Animation
| Element | Duration | Easing |
|---|---|---|
| Code block highlight | 0.1s ramp | Ease Out |
| Panel expansion | 0.3s | Spring |
| Interactive feedback | 0.1s | Ease Out |
| Error flash | 0.5s | Fade |

## Audio Design
| Event | Sound | Volume |
|---|---|---|
| Code generation complete | Soft chime | 0.5 |
| Error detected | Alert tone | 0.7 |
| Success | Celebratory ding | 0.4 |
| Ambient | Optional background | -40 dB |

## UI Components
### Code Block
```lua
-- Generated code with syntax highlighting
local function generateScript(task)
    local model = readModelConfig()
    return ollama.chat(model, { prompt = task })
end
```
- Light/dark theme toggle
- Copy button
- Error highlighting

### Model Selector
- Dropdown to choose local LLM
- Shows battery/health status
- Model download progress

### Workflow Steps
1. Describe task in natural language
2. AI generates code
3. User reviews + debugs
4. Test in Studio
5. Iterate

## Design Principles
- **Readable code:** Generated code follows Roblox Luau conventions
- **Local-first:** No cloud, no API keys, fully private
- **Reproducible:** Single shared state, clear pipeline
- **Accessible:** High contrast, clear feedback, keyboard navigation

## Platform Notes
- **Roblox Studio:** Debug build
- **Terminal:** CLI for model config and status
- **Browser:** Ollama UI (if using OpenWebUI)

---

*Design by LYTA.EXE — AI Roblox Studio ✨*
