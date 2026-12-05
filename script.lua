-- Sp3arParvus Lite (Only Aimbot & ESP) - RU Version
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Config = {
    AimEnabled = true,
    AimFOV = 150,
    AimPart = "Head",
    AimSmoothness = 0.3,
    ESPEnabled = true,
    ShowName = true,
    ShowDistance = true,
    ESPColor = Color3.fromRGB(252, 149, 175)
}

local ESPObjects = {}

-- ================= UI МЕНЮ =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Sp3arUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 280)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)

-- Заголовок
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 6)

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -20, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Sp3arParvus | Аим + ВХ"
TitleText.TextColor3 = Config.ESPColor
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 14
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

-- Боковое меню (Кнопки)
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 120, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Sidebar.Parent = MainFrame

local AimTabBtn = Instance.new("TextButton")
AimTabBtn.Size = UDim2.new(1, -10, 0, 35)
AimTabBtn.Position = UDim2.new(0, 5, 0, 10)
AimTabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
AimTabBtn.Text = "Аимбот"
AimTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AimTabBtn.Font = Enum.Font.GothamSemibold
AimTabBtn.TextSize = 13
AimTabBtn.Parent = Sidebar
Instance.new("UICorner", AimTabBtn).CornerRadius = UDim.new(0, 4)

local EspTabBtn = Instance.new("TextButton")
EspTabBtn.Size = UDim2.new(1, -10, 0, 35)
EspTabBtn.Position = UDim2.new(0, 5, 0, 50)
EspTabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
EspTabBtn.Text = "ВХ (ESP)"
EspTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspTabBtn.Font = Enum.Font.GothamSemibold
EspTabBtn.TextSize = 13
EspTabBtn.Parent = Sidebar
Instance.new("UICorner", EspTabBtn).CornerRadius = UDim.new(0, 4)

-- Контейнер для контента
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -120, 1, -40)
Content.Position = UDim2.new(0, 120, 0, 40)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

-- Страница Аимбота
local AimPage = Instance.new("Frame")
AimPage.Size = UDim2.new(1, 0, 1, 0)
AimPage.BackgroundTransparency = 1
AimPage.Visible = true
AimPage.Parent = Content

-- Страница ВХ
local EspPage = Instance.new("Frame")
EspPage.Size = UDim2.new(1, 0, 1, 0)
EspPage.BackgroundTransparency = 1
EspPage.Visible = false
EspPage.Parent = Content

-- Переключение вкладок
AimTabBtn.MouseButton1Click:Connect(function()
    AimPage.Visible = true
    EspPage.Visible = false
end)

EspTabBtn.MouseButton1Click:Connect(function()
    AimPage.Visible = false
    EspPage.Visible = true
end)

-- Функция создания переключателя (Toggle)
local function CreateToggle(parent, text, defaultState, yPos, callback)
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 250, 0, 30)
    ToggleBtn.Position = UDim2.new(0, 15, 0, yPos)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    ToggleBtn.Text = text .. ": " .. (defaultState and "ВКЛ" or "ВЫКЛ")
    ToggleBtn.TextColor3 = defaultState and Config.ESPColor or Color3.fromRGB(150, 150, 150)
    ToggleBtn.Font = Enum.Font.Gotham
    ToggleBtn.TextSize = 12
    ToggleBtn.Parent = parent
    Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 4)

    local state = defaultState
    ToggleBtn.MouseButton1Click:Connect(function()
        state = not state
        ToggleBtn.Text = text .. ": " .. (state and "ВКЛ" or "ВЫКЛ")
        ToggleBtn.TextColor3 = state and Config.ESPColor or Color3.fromRGB(150, 150, 150)
        callback(state)
    end)
end

-- Заполнение Аимбота
CreateToggle(AimPage, "Аимбот (ПКМ)", Config.AimEnabled, 10, function(state) Config.AimEnabled = state end)
CreateToggle(AimPage, "Целиться в голову", true, 50, function(state) Config.AimPart = state and "Head" or "HumanoidRootPart" end)

-- Заполнение ВХ
CreateToggle(EspPage, "Включить ВХ", Config.ESPEnabled, 10, function(state) 
    Config.ESPEnabled = state
    for _, esp in pairs(ESPObjects) do
        esp.Highlight.Enabled = state
        esp.Billboard.Enabled = state
    end
end)
CreateToggle(EspPage, "Показывать имена", Config.ShowName, 50, function(state) Config.ShowName = state end)
CreateToggle(EspPage, "Показывать дистанцию", Config.ShowDistance, 90, function(state) Config.ShowDistance = state end)

-- Круг FOV (Визуальный)
local FovCircle = Instance.new("Frame")
FovCircle.Size = UDim2.new(0, Config.AimFOV, 0, Config.AimFOV)
FovCircle.Position = UDim2.new(0.5, -Config.AimFOV/2, 0.5, -Config.AimFOV/2)
FovCircle.BackgroundTransparency = 1
FovCircle.BorderSizePixel = 2
FovCircle.BorderColor3 = Config.ESPColor
FovCircle.Visible = false
FovCircle.Parent = ScreenGui

-- ================= ЛОГИКА ВХ (ESP) =================
local function CreateESP(player)
    if player == LocalPlayer then return end
    
    local Highlight = Instance.new("Highlight")
    Highlight.Name = "Sp3arHL"
    Highlight.FillColor = Config.ESPColor
    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    Highlight.FillTransparency = 0.5
    Highlight.Enabled = Config.ESPEnabled
    Highlight.Parent = player.Character

    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "Sp3arBB"
    Billboard.Size = UDim2.new(0, 200, 0, 50)
    Billboard.StudsOffset = Vector3.new(0, 3, 0)
    Billboard.AlwaysOnTop = true
    Billboard.Enabled = Config.ESPEnabled
    Billboard.Parent = player.Character:FindFirstChild("Head") or player.Character:FindFirstChild("HumanoidRootPart")

    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Config.ESPColor
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextSize = 14
    TextLabel.TextStrokeTransparency = 0
    TextLabel.Parent = Billboard

    ESPObjects[player] = {Highlight = Highlight, Billboard = Billboard, Text = TextLabel}
end

local function RemoveESP(player)
    if ESPObjects[player] then
        ESPObjects[player].Highlight:Destroy()
        ESPObjects[player].Billboard:Destroy()
        ESPObjects[player] = nil
    end
end

-- ================= ЛОГИКА АИМБОТА =================
local function GetClosestTarget()
    local closestPart = nil
    local shortestDistance = Config.AimFOV
    local screenCenter = Camera.ViewportSize / 2
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local part = player.Character:FindFirstChild(Config.AimPart)
            if part then
                local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                    if dist < shortestDistance then
                        shortestDistance = dist
                        closestPart = part
                    end
                end
            end
        end
    end
    return closestPart
end

-- ================= ОСНОВНОЙ ЦИКЛ =================
RunService.RenderStepped:Connect(function()
    -- Отрисовка FOV круга
    FovCircle.Visible = Config.AimEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    FovCircle.Size = UDim2.new(0, Config.AimFOV, 0, Config.AimFOV)
    FovCircle.Position = UDim2.new(0.5, -Config.AimFOV/2, 0.5, -Config.AimFOV/2)

    -- Аимбот (работает только при зажатой ПКМ)
    if Config.AimEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = GetClosestTarget()
        if target then
            local targetPos = Camera:WorldToViewportPoint(target.Position)
            local center = Camera.ViewportSize / 2
            local deltaX = targetPos.X - center.X
            local centerY = (Camera.ViewportSize.Y / 2) - 36 -- Поправка на GUI Inset
            local deltaY = targetPos.Y - centerY
            
            -- Плавное движение мыши
            if mousemoverel then
                mousemoverel(deltaX * Config.AimSmoothness, deltaY * Config.AimSmoothness)
            end
        end
    end

    -- Обновление дистанции и имен в ВХ
    if Config.ESPEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        for player, esp in pairs(ESPObjects) do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Head") then
                local dist = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude)
                
                local text = ""
                if Config.ShowName then text = player.Name end
                if Config.ShowDistance then text = text .. (Config.ShowName and " | " or "") .. "[" .. dist .. "м]" end
                
                esp.Text.Text = text
            end
        end
    end
end)

-- ================= ИВЕНТЫ ИГРОКОВ =================
for _, player in ipairs(Players:GetPlayers()) do
    if player.Character then CreateESP(player) end
    player.CharacterAdded:Connect(function() task.wait(1) CreateESP(player) end)
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function() task.wait(1) CreateESP(player) end)
end)

Players.PlayerRemoving:Connect(RemoveESP)

-- Скрыть меню по Right Shift
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

print("[Sp3arParvus Lite] Успешно загружен. Аимбот: ПКМ | Скрыть меню: Right Shift")
