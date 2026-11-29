--[[
DrinkController.lua — Drink vertex interaction controller
Handles drink vertex touch detection and hydration update
]]--

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local state = {
    health = 0,
    lastTouch = 0,
    drinkCooldown = 0,
    maxHydration = 100,
    drinkAmount = 1,
}

local CONFIG = {
    drinkCooldown = 30,
    boundaryRadius = 20,
    waveInterval = 30,
}

local drinkVertex = Workspace:FindFirstChild("DrinkVertex")
local ocean = Workspace:FindFirstChild("Ocean")
local restPoint = Workspace:FindFirstChild("RestPoint")

local function playSplash()
    if not drinkVertex then return end
    local clone = Instance.new("ParticleEmitter")
    clone.Name = "Splash"
    clone.Lifetime = NumberRange.new(1, 2)
    clone.Rate = 20
    clone.Speed = NumberRange.new(2, 5)
    clone.Color = ColorSequence.new(Color3.fromRGB(100, 180, 255))
    clone.Size = NumberSequence.new(1, 5)
    clone.Parent = drinkVertex
    clone:Emit(20)
    task.wait(1)
    clone:Destroy()
end

local function onDrink(vertex, player)
    local now = tick()
    if now - state.lastTouch < CONFIG.drinkCooldown then return end
    state.lastTouch = now
    state.drinkCooldown = CONFIG.drinkCooldown

    state.health = math.min(state.health + state.drinkAmount, state.maxHydration)

    -- Tell client to update display
    	local remoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
    	local drinkRemote = remoteEvents:WaitForChild("DrinkEvent")
    	if Players:GetPlayerFromCharacter(player.Character) then
    		drinkRemote:FireClient(player, state.health)
    	end

    -- Trigger splash
    playSplash()
    print("💧 Drink! Hydration: " .. state.health .. "/" .. state.maxHydration)
end

local function onCharacterMovement(player)
    local root = player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local dist = (root.Position - restPoint.Position).Magnitude
    if dist > CONFIG.boundaryRadius then
        root.CFrame = restPoint.CFrame
    end
end

UserInputService.TouchEnded:Connect(function(input)
    local char = input.Parent
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local pos = root.Position
    local point = drinkVertex and drinkVertex.Position or Vector3.new()
    if (point - pos).Magnitude <= 5 then
        local player = Players:GetPlayerFromCharacter(char)
        if player then
            onDrink(drinkVertex, player)
        end
    end
end)

print("🎯 DrinkController loaded")
