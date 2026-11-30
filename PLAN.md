# 3–7 Day Plan — AI Roblox Studio Setup

## Day 0 — Scaffold & handshake  ✅ DONE
- [x] git init + directory tree (00-plan, 01-places, 02-scripts, 03-assets, 04-testing, 05-docs)
- [x] Roblox Studio template + Blender MCP workspace configured (local AI hub: Ollama, OpenWebUI, AnythingLLM all up)
- [x] Tool handshake: Studio MCP + Blender MCP configured

## Day 1 — Model config & handshake  ✅ DONE
- [x] Ollama model selection (qwen2.5-coder:7b for coding, 14b for kawaii)
- [x] Create `.ollama-model` config for the repo
- [x] Verify agent connection to local models
- [x] Set up Ollama server via start-local-ai.sh

## Day 2 — Workflow docs
- [x] CONTRIBUTING.md: full workflow for AI-assisted Roblox dev
- [ ] Contribution standards & code style
- [ ] Model configuration guide

## Day 3 — Integration scripts
- [ ] Ollama API call helper (python/roblox-compatible)
- [ ] `.ollama-model` template + usage examples
- [ ] Start-local-ai.sh launcher script

## Day 4 — Quality docs
- [ ] QA workflow guide
- [ ] Testing checklist
- [ ] Reliability docs (connection monitoring)

## Day 5–7 — Polish to v1
- [ ] Documentation complete
- [ ] Handshake verified end-to-end
- [ ] Final verification & handoff

## Roles

| Name | Role | One job |
|---|---|---|
| Desk | Chief of Staff | Keep the studio on schedule; dispatch; own the MVP |
| Tess | Lead Developer | Produce the tool config scripts + API helpers |
| Whizz | QA / Tester | Verify handshake, test the tool, feedback loop |

## Risk & kill criteria

- If Ollama cannot serve qwen2.5-coder:7b locally → scale to 14b or escalate
- If Studio MCP handshake fails → re-scope to CLI-only workflow
- MVP done when: model config, handshake, docs, and verification all pass

## Evidence log

Each phase write `04-testing/<phase>.md` + leave an artifact. Lead consolidates.
