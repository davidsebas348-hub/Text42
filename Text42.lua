-- TP GUI DisplayName (FIX FINAL MOBILE)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

-- Esperar personaje
if not LP.Character then
    LP.CharacterAdded:Wait()
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "TP_GUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = LP:WaitForChild("PlayerGui")

-- Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 100)
frame.Position = UDim2.new(0.1, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,10)

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.BackgroundTransparency = 1
title.Text = "TP Players"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

-- Scroll
local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.new(0, 5, 0, 30)
scroll.Size = UDim2.new(1, -10, 1, -35)
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.ScrollBarThickness = 5
scroll.BackgroundTransparency = 1
scroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,4)
layout.Parent = scroll

-- Drag mobile
local dragging = false
local dragStart, startPos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- TP
local function tpTo(plr)
    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame =
            plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
    end
end

-- Botón jugador
local function addPlayer(plr)
    if plr == LP then return end

    -- esperar DisplayName real
    repeat task.wait() until plr.DisplayName ~= nil

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -5, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
    btn.Text = plr.DisplayName
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.Gotham
    btn.TextScaled = true
    btn.Parent = scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,6)

    btn.Activated:Connect(function()
        tpTo(plr)
    end)

    task.wait()
    scroll.CanvasSize = UDim2.new(0,0,0, layout.AbsoluteContentSize.Y + 5)
end

-- Cargar jugadores existentes
for _,p in ipairs(Players:GetPlayers()) do
    task.spawn(addPlayer, p)
end

-- Nuevos jugadores
Players.PlayerAdded:Connect(function(p)
    task.spawn(addPlayer, p)
end)
