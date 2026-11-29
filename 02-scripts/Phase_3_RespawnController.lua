--[[
RespawnController.lua — Shore respawn handler
Handles auto-respawn when player runs out of hydration
]]--

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local restPoint = Workspace:FindFirstChild("RestPoint")

local state = {
    isDead = false,
}

local function handleRespawn(player)
    state.isDead = false
    local character = player.Character
    if character then
        local root = character:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = restPoint.CFrame
        end
        print("🔄 Respawned at shore")
    end
end

local function checkHydration(player)
    if state.isDead then return end
    local character = player.Character
    if not character then return end
    
    -- Check if player is dry (low hydration)
    local healthDisplay = game:GetService("ReplicatedStorage"):FindFirstChild("HealthDisplay")
    if healthDisplay and healthDisplay.Value <= 0 then
        state.isDead = true
        handleRespawn(player)
    end
end

-- Check every 2 seconds
while task.wait(1) do
    for _, player in ipairs(Players:GetPlayers()) do
        checkHydration(player)
    end
end

print("💀 RespawnController loaded")
