local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "King Script V1", LoadingTitle = "King Script", LoadingSubtitle = "by King Team"})

-- Tabs
local MainTab = Window:CreateTab("Main", nil)
local VisualTab = Window:CreateTab("Visual", nil)
local TeleportTab = Window:CreateTab("Teleport", nil)

-- [Main Tab]
local SpeedSlider = MainTab:CreateSlider({
    Name = "Speed Boost", Range = {20, 100}, Increment = 1, CurrentValue = 20,
    Callback = function(v) game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v end
})
MainTab:CreateToggle({
    Name = "Inf Jump", Callback = function(v) _G.InfJump = v end
})
game:GetService("UserInputService").JumpRequest:Connect(function() 
    if _G.InfJump then game.Players.LocalPlayer.Character.Humanoid:ChangeState("Jumping") end 
end)

-- [Visual Tab]
VisualTab:CreateToggle({
    Name = "FullBright", Callback = function(v) game.Lighting.Ambient = v and Color3.new(1,1,1) or Color3.fromRGB(70,70,70) end
})
VisualTab:CreateToggle({
    Name = "ESP Players", Callback = function(v)
        _G.ESP = v
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= game.Players.LocalPlayer and p.Character then
                if v then
                    local esp = Instance.new("Highlight", p.Character); esp.Name = "KingESP"
                    esp.FillColor = Color3.new(0, 1, 0); esp.OutlineColor = Color3.new(1, 1, 1)
                else if p.Character:FindFirstChild("KingESP") then p.Character.KingESP:Destroy() end end
            end
        end
    end
})

-- [Teleport Tab]
local SelectedPlayer = nil
local Dropdown = TeleportTab:CreateDropdown({
    Name = "Select Player", Options = {},
    Callback = function(v) SelectedPlayer = v end
})
TeleportTab:CreateButton({
    Name = "Teleport to Player", Callback = function()
        local target = game.Players[SelectedPlayer]
        if target and target.Character then
            game:GetService("TweenService"):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(1), {CFrame = target.Character.HumanoidRootPart.CFrame}):Play()
        end
    end
})

-- [Tool Click TP]
TeleportTab:CreateButton({
    Name = "Tool Click TP", Callback = function()
        local tool = Instance.new("Tool", game.Players.LocalPlayer.Backpack); tool.Name = "Click TP"
        tool.Activated:Connect(function()
            local mouse = game.Players.LocalPlayer:GetMouse()
            if mouse.Hit then
                local pos = mouse.Hit.p
                if pos.Y > -1000 then -- Kiểm tra bề mặt
                    game:GetService("TweenService"):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(1), {CFrame = CFrame.new(pos)}):Play()
                else
                    Rayfield:Notify({Title = "Error", Content = "Vị trí không hợp lệ!", Duration = 3})
                end
            end
        end)
    end
})

-- Update Dropdown list
game.Players.PlayerAdded:Connect(function() 
    local list = {}
    for _, p in pairs(game.Players:GetPlayers()) do table.insert(list, p.Name) end
    Dropdown:Refresh(list)
end)
