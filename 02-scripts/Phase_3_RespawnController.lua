--[[
RespawnController.lua — Shore respawn handler
Handles auto-respawn when player runs out of hydration

Dependencies: Phase_1_CoreLoop.lua handles the main loop and health display.
This file only handles the respawn action when triggered.
]]--

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local restPoint = Workspace:FindFirstChild("RestPoint")

-- Health display singleton (IntValue storing hydration)
local healthDisplay = ReplicatedStorage:FindFirstChild("HealthDisplay")

local state = {
	isDead = false,
	respawnCooldown = 0,
}

-- Handle respawn
local function handleRespawn(player)
	local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
	local root = player.Character:FindFirstChild("HumanoidRootPart")
	if root then
		root.CFrame = restPoint.CFrame
		-- Add CCD for smooth turning
		humanoid and (humanoid.AdditionalCCD = true)
	end
	print("🔄 Respawned at shore")
end

-- Check if player is dry (called by main loop)
local function checkHydration(player, isDead)
    if isDead then return end
    local character = player.Character
    if not character then return end

    -- Check if player is dry
    if healthDisplay and healthDisplay.Value <= 0 then
        state.isDead = true
        handleRespawn(player)
    end
end

-- Listen to health display changes to trigger respawn
game:GetService("RunService").Heartbeat:Connect(function(dt)
    if state.respawnCooldown > 0 then
        state.respawnCooldown = state.respawnCooldown - dt
        if state.respawnCooldown <= 0 then
            state.respawnCooldown = 0
            state.isDead = false
        end
    end

    -- Check all players
    for _, player in ipairs(Players:GetPlayers()) do
        checkHydration(player, state.isDead)
    end
end)

-- Print ready message
print("🚪 RespawnController loaded — waiting for main loop to trigger.")

-- Yield so the script doesn't fail (uses wait to keep the thread alive)
task.wait()
