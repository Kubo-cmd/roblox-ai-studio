--[[
InteractController.lua — Interact vertex interaction controller
Handles interact vertex touch detection and hydration update
]]--

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local state = {
    health = 0,
    lastTouch = 0,
    interactCooldown = 0,
    maxHydration = 100,
    interactAmount = 1,
}

local CONFIG = {
    interactCooldown = 30,
    boundaryRadius = 20,
    waveInterval = 30,
}

local interactVertex = Workspace:FindFirstChild("InteractVertex")
local game = Workspace:FindFirstChild("Game")
local restPoint = Workspace:FindFirstChild("RestPoint")

local function playSplash()
    if not interactVertex then return end
    local clone = Instance.new("ParticleEmitter")
    clone.Name = "Splash"
    clone.Lifetime = NumberRange.new(1, 2)
    clone.Rate = 20
    clone.Speed = NumberRange.new(2, 5)
    clone.Color = ColorSequence.new(Color3.fromRGB(100, 180, 255))
    clone.Size = NumberSequence.new(1, 5)
    clone.Parent = interactVertex
    clone:Emit(20)
    task.wait(1)
    clone:Destroy()
end

local function onInteract(vertex, player)
    local now = tick()
    if now - state.lastTouch < CONFIG.interactCooldown then return end
    state.lastTouch = now
    state.interactCooldown = CONFIG.interactCooldown

    state.health = math.min(state.health + state.interactAmount, state.maxHydration)

    -- Tell client to update display
    	local remoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
    	local interactRemote = remoteEvents:WaitForChild("InteractEvent")
    	if Players:GetPlayerFromCharacter(player.Character) then
    		interactRemote:FireClient(player, state.health)
    	end

    -- Trigger splash
    playSplash()
    print("💧 Interact! Hydration: " .. state.health .. "/" .. state.maxHydration)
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
    local point = interactVertex and interactVertex.Position or Vector3.new()
    if (point - pos).Magnitude <= 5 then
        local player = Players:GetPlayerFromCharacter(char)
        if player then
            onInteract(interactVertex, player)
        end
    end
end)

print("🎯 InteractController loaded")
