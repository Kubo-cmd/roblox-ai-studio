--[[
main.lua — AI Roblox Game
Core loop: spawn → explore → interact → hydration meter → score wave → respawn
]]--

-- Config
local CONFIG = {
	interactCooldown = 30,          -- seconds between interacts
	timerMax = 30,              -- seconds to show score wave
	hydrationPerInteract = 1,      -- hydration units per interact
	maxHydration = 100,         -- max hydration
	boundaryRadius = 20,        -- studs from rest point before auto-return
}

-- Service references
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

-- State
local state = {
	player = nil,
	driver = nil,
	health = 0,
	timer = 0,
	interactCooldown = 0,
	lastTouch = 0,
	splash = nil,
	waving = false,
	isDead = false,
}

-- Find the core parts
local game = Workspace:FindFirstChild("Game")
local shore = Workspace:FindFirstChild("Shore")
local restPoint = Workspace:FindFirstChild("RestPoint")
local interactVertex = Workspace:FindFirstChild("InteractVertex")

-- Make sure the environment parts are visible
if game then game.Transparency = 0 end
if shore then shore.Transparency = 0 end
if restPoint then restPoint.Transparency = 0 end
if interactVertex then interactVertex.Transparency = 0 end

-- Remote events
local remoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local interactEvent = remoteEvents:WaitForChild("InteractEvent")
local respawnEvent = remoteEvents:WaitForChild("RespawnEvent")

-- Hydratation display (client)
local healthDisplay = Instance.new("IntValue")
healthDisplay.Name = "HealthDisplay"
healthDisplay.Value = 0
healthDisplay.Parent = ReplicatedStorage

-- Helper: round to 1 decimal
local function round(num, places)
	local mult = 10 ^ (places or 0)
	return math.floor(num * mult + 0.5) / mult
end

-- Helper: play splash particle
local function playSplash()
	if not state.splash then
		local clone = Instance.new("ParticleEmitter")
		clone.Name = "Splash"
		clone.Lifetime = NumberRange.new(1, 2)
		clone.Rate = 20
		clone.Speed = NumberRange.new(2, 5)
		clone.Color = ColorSequence.new(Color3.fromRGB(100, 180, 255))
		clone.Parent = interactVertex
	end
end


-- Handle respawn
local function handleRespawn(player)
	state.isDead = false
	local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
	local root = player.Character:FindFirstChild("HumanoidRootPart")
	if root then
		root.CFrame = restPoint.CFrame
		-- Add CCD for smooth turning
		humanoid and (humanoid.AdditionalCCD = true)
	end
end

-- Timer tick (called every 30 seconds)
local function onTimerTick()
	state.timer = state.timer + 1
	if state.timer >= CONFIG.timerMax then
		-- Score wave!
		state.timer = 0
		-- Trigger celebration particles
		local celebration = Instance.new("ParticleEmitter")
		celebration.Name = "ScoreWave"
		celebration.Lifetime = NumberRange.new(1, 3)
		celebration.Rate = 50
		celebration.Color = ColorSequence.new(Color3.fromRGB(255, 200, 100))
		celebration.Parent = Workspace
		print("🎉 Score wave! Hydration: " .. state.health)
	end
end

-- Handle interact from water surface
local function onInteract(vertex)
	local now = tick()
	if now - state.lastTouch < CONFIG.interactCooldown then return end
	state.lastTouch = now
	state.interactCooldown = CONFIG.interactCooldown

	-- Increment hydration
	state.health = math.min(state.health + 1, CONFIG.maxHydration)
	healthDisplay.Value = state.health

	-- Trigger splash
	playSplash()
end

-- Drift detection
local function onCharacterMovement(character)
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root or state.isDead then return end
	local rest = restPoint.CFrame.Position
	local dist = (root.Position - rest).Magnitude
	if dist > CONFIG.boundaryRadius then
		-- Auto-return to shore
		
		root.CFrame = restPoint.CFrame
		-- Flash warning
		local warn = Instance.new("SurfaceGui")
		warn.Name = "DriftWarning"
		warn.Size = UDim2.new(1, 0, 1, 0)
		warn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
		warn.Parent = root
		task.wait(1)
		warn:Destroy()
	end
end

-- Main loop
game:GetService("RunService").Heartbeat:Connect(function(dt)
	-- Update cooldown
	if state.interactCooldown > 0 then
		state.interactCooldown = state.interactCooldown - dt
	end

	-- Update health display (client)
	if healthDisplay and healthDisplay.Parent == ReplicatedStorage then
		healthDisplay.Value = math.min(state.health, CONFIG.maxHydration)
	end

	-- Track player movement
	if state.player then
		local character = state.player.Character
		if character then
			onCharacterMovement(character)
		end
	end

end)

-- Client-side: touch input for interacting
UserInputService.TouchEnded:Connect(function(input)
	local char = input.Parent
	local root = char:FindFirstChild("HumanoidRootPart")
	local pos = root and root.Position or (char:FindFirstChild("Head") and char.Head.Position) or Vector3.new()
	local point = interactVertex and interactVertex.Position or pos
	if (point - pos).Magnitude <= 5 then
		local player = game.Players:GetPlayerFromCharacter(char)
		if player then
			state.player = player
			onInteract(interactVertex)
		end
	end
end)

print("🚀 AI Roblox Game loaded. Core loop ready.")
