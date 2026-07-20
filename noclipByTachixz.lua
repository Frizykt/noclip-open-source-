-- Ryzen Noclip Script v1.0
-- Oceanic Theme Menu + Noclip

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Player = Players.LocalPlayer
local Character = Player.Character
local Humanoid = Character and Character:FindFirstChild("Humanoid")
local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")

-- Состояние noclip
local noclipEnabled = false
local noclipConn = nil

-- Функция Noclip
local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    
    if noclipEnabled then
        if noclipConn then noclipConn:Disconnect() end
        noclipConn = RunService.Stepped:Connect(function()
            local char = Player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if noclipConn then
            noclipConn:Disconnect()
            noclipConn = nil
        end
        local char = Player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- UI: Oceanic Menu (ScreenGui)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RyzenNoclipMenu"
screenGui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 160)
frame.Position = UDim2.new(0.5, -110, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(0, 30, 50)
frame.BackgroundTransparency = 0.15
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.fromRGB(0, 180, 255)
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Градиентный океанический фон (через уголки)
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 5)
title.BackgroundTransparency = 1
title.Text = "🌊 Ryzen Noclip"
title.TextColor3 = Color3.fromRGB(120, 220, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.8, 0, 0, 40)
btn.Position = UDim2.new(0.1, 0, 0.4, 10)
btn.BackgroundColor3 = Color3.fromRGB(0, 80, 130)
btn.TextColor3 = Color3.fromRGB(180, 240, 255)
btn.Text = "NOCLIP: ВЫКЛ"
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.BorderSizePixel = 1
btn.BorderColor3 = Color3.fromRGB(0, 200, 255)
btn.Parent = frame

local cornerBtn = Instance.new("UICorner")
cornerBtn.CornerRadius = UDim.new(0, 8)
cornerBtn.Parent = btn

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0.8, 10)
status.BackgroundTransparency = 1
status.Text = "Статус: OFF"
status.TextColor3 = Color3.fromRGB(100, 200, 255)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = frame

-- Обновление кнопки и статуса
local function updateUI()
    if noclipEnabled then
        btn.Text = "NOCLIP: ВКЛ"
        status.Text = "Статус: ON"
        btn.BackgroundColor3 = Color3.fromRGB(0, 130, 200)
    else
        btn.Text = "NOCLIP: ВЫКЛ"
        status.Text = "Статус: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(0, 80, 130)
    end
end

btn.MouseButton1Click:Connect(function()
    toggleNoclip()
    updateUI()
end)

-- Уведомление (справа снизу, 2 секунды)
local notify = Instance.new("Frame")
notify.Size = UDim2.new(0, 200, 0, 40)
notify.Position = UDim2.new(1, -210, 1, -50)
notify.BackgroundColor3 = Color3.fromRGB(0, 40, 70)
notify.BackgroundTransparency = 0.2
notify.BorderSizePixel = 2
notify.BorderColor3 = Color3.fromRGB(0, 200, 255)
notify.Parent = screenGui

local notifyCorner = Instance.new("UICorner")
notifyCorner.CornerRadius = UDim.new(0, 10)
notifyCorner.Parent = notify

local notifyLabel = Instance.new("TextLabel")
notifyLabel.Size = UDim2.new(1, 0, 1, 0)
notifyLabel.BackgroundTransparency = 1
notifyLabel.Text = "✅ Execute"
notifyLabel.TextColor3 = Color3.fromRGB(150, 230, 255)
notifyLabel.TextScaled = true
notifyLabel.Font = Enum.Font.GothamBold
notifyLabel.Parent = notify

-- Показать уведомление и скрыть через 2 секунды
notify.Visible = true
task.wait(2)
notify.Visible = false

-- Инициализация UI
updateUI()

-- Базовый сброс при респавне
Player.CharacterAdded:Connect(function(char)
    Character = char
    RootPart = char:FindFirstChild("HumanoidRootPart")
    Humanoid = char:FindFirstChild("Humanoid")
    if noclipEnabled then
        task.wait(0.5)
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
