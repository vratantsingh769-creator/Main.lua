local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
 Name = "Muscle Beach Arena | God Hub ",
 LoadingTitle = "Executing Script...",
 LoadingSubtitle = "Created in VS Code",
 ConfigurationSaving = { Enabled = false },
 Theme = "Ocean" 
})

getgenv().AutoLift = false
getgenv().AutoRebirth = false
getgenv().AntiAFK = false

local FarmTab = Window:CreateTab(" Auto Farm", 4483362458)
local PlayerTab = Window:CreateTab(" Player Boost", 4483362458)
local TeleportTab = Window:CreateTab(" Teleports", 4483362458)

FarmTab:CreateToggle({
 Name = "Auto-Lift / Punch (Fast)",
•
•
•
•
 CurrentValue = false,
 Callback = function(Value)
getgenv().AutoLift = Value
 task.spawn(function()
while getgenv().AutoLift do
 task.wait(0.1)
game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("LiftEvent"):FireServer()
end
end)
 end,
})

FarmTab:CreateToggle({
 Name = "Auto Rebirth",
 CurrentValue = false,
 Callback = function(Value)
getgenv().AutoRebirth = Value
 task.spawn(function()
while getgenv().AutoRebirth do
 task.wait(1.0)
game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("RebirthEvent"):FireServer()
end
end)
 end,
})
PlayerTab:CreateSlider({
 Name = "WalkSpeed Multiplier",
 Range = {16, 300},
 Increment = 1,
 CurrentValue = 16,
 Callback = function(Value)
 game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
 end,
})

PlayerTab:CreateToggle({
 Name = "Anti-AFK (24/7 Farming)",
 CurrentValue = false,
 Callback = function(Value)
getgenv().AntiAFK = Value
if getgenv().AntiAFK then
local VirtualUser = game:GetService("VirtualUser")
 game.Players.LocalPlayer.Idled:Connect(function()
if getgenv().AntiAFK then
 VirtualUser:CaptureController()
 VirtualUser:ClickButton2(Vector2.new())
end
end)
end
 end,
})

TeleportTab:CreateButton({
 Name = "Teleport to Main Gym / Spawn",
 Callback = function()
 game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
 end,
})
TeleportTab:CreateButton({
 Name = "Teleport to VIP Beach Arena",
 Callback = function()
 game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(500, 10, 500)
 end,
})
