# 🤝 Contributing to AI Roblox Studio

Thanks for your interest in improving AI Roblox Studio! This document covers the basics for contributors.

## Workflow

### 1. Describe the task
Feed the AI a clear description:

```
You are an expert Roblox developer. Write a Roblox Luau script that:
- [task description]
```

### 2. Generate the code
Use Ollama to generate the script in real time. Wait for the response to come back.

### 3. Debug in Studio
- Open the place in Roblox Studio
- Play mode → test your script
- Fix bugs in the generated code

### 4. Verify the build
```bash
rojo build -o place.rbxl
```

### 5. QA
- Check that the core loop works
- Verify state management is correct
- Ensure no console errors

## Code Style

- Use 2-space indentation
- Use `--[[ comment ]]` for block comments
- Use `-- comment` for single-line comments
- Name local variables with camelCase
- Name functions with PascalCase

## Testing

### Manual Testing Steps
1. Build: `rojo build -o place.rbxl`
2. Open in Roblox Studio
3. Play mode → verify core loop
4. Test each feature
5. Ensure no console errors

### What to Test
- [ ] Core loop works
- [ ] State management is correct
- [ ] No console errors on load
- [ ] Build compiles without errors

## Reporting Bugs

When reporting a bug, please include:
1. Roblox Studio version
2. Steps to reproduce
3. Expected behavior
4. Actual behavior
5. Console errors (if any)

## Feature Requests

Feature requests are welcome! Please:
1. Check existing issues first
2. Describe the use case
3. Explain how it fits the toolkit
4. Provide mockups if possible

## Security

- Never commit secrets, API keys, or sensitive data
- Review the `.gitignore` before committing
- Use `git add -p` to review changes before committing

## License

MIT — Do whatever you want with this code. ✨

*Built by Kubo-cmd with AI assistance and 🐱 love ✨*
