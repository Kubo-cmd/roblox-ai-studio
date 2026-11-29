--[[
HealthDisplay.lua — Client-side hydration display
Shows the hydration meter to the player
]]--

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local Players = game:GetService("Players")

local healthDisplay = Instance.new("IntValue")
healthDisplay.Name = "HealthDisplay"
healthDisplay.Value = 0
healthDisplay.Parent = ReplicatedStorage

local function updateDisplay()
    local value = healthDisplay.Value
    print("📊 Health: " .. value .. "/" .. 100)
end

-- Update display periodically
while task.wait(1) do
    updateDisplay()
end

print("📱 HealthDisplay loaded")
