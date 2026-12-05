-- Sp3arParvus v2.0 (Silent Aim + Drawing ESP) - RU Version
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Проверка на наличие Drawing API (если нет - ESP не будет рисоваться)
local hasDrawing = pcall(function() return Drawing.new("Line") end)

local Config = {
    -- Аимбот
    AimEnabled = true,
    SilentAim = true,       -- Если true, курсор не двигается. Если false, работает как раньше.
    AimPart = "Head",
    AimFOV = 150,
    Prediction = 0.165,     -- Время полета пули (настройте под игру)
    TeamCheck = true,
    
    -- ESP (ВХ)
    ESPEnabled = true,
    BoxESP = true,
    HealthESP = true,
    NameESP = true,
    ESPColor = Color3.fromRGB(255, 100, 150)
}

-- ================= UI МЕНЮ =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Sp3arUI_v2"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 450, 0, 320)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 6)

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -20, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Sp3ar v2 | Silent Aim & ESP"
TitleText.TextColor3 = Config.ESPColor
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 14
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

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

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -120, 1, -40)
Content.Position = UDim2.new(0, 120, 0, 40)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local AimPage = Instance.new("Frame")
AimPage.Size = UDim2.new(1, 0, 1, 0)
AimPage.BackgroundTransparency = 1
AimPage.Parent = Content

local EspPage = Instance.new("Frame")
EspPage.Size = UDim2.new(1, 0, 1, 0)
EspPage.BackgroundTransparency = 1
EspPage.Visible = false
EspPage.Parent = Content

AimTabBtn.MouseButton1Click:Connect(function() AimPage.Visible = true; EspPage.Visible = false end)
EspTabBtn.MouseButton1Click:Connect(function() AimPage.Visible = false; EspPage.Visible = true end)

local function CreateToggle(parent, text, defaultState, yPos, callback)
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 280, 0, 30)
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

-- Настройки Аимбота
CreateToggle(AimPage, "Аимбот (ПКМ)", Config.AimEnabled, 10, function(s) Config.AimEnabled = s end)
CreateToggle(AimPage, "Silent Aim (Бесшумный)", Config.SilentAim, 50, function(s) Config.SilentAim = s end)
CreateToggle(AimPage, "Team Check (Свои)", Config.TeamCheck, 90, function(s) Config.TeamCheck = s end)
CreateToggle(AimPage, "Целиться в голову", true, 130, function(s) Config.AimPart = s and "Head" or "HumanoidRootPart" end)

-- Настройки ВХ
CreateToggle(EspPage, "Включить ВХ", Config.ESPEnabled, 10, function(s) Config.ESPEnabled = s end)
CreateToggle(EspPage, "Квадраты (Box)", Config.BoxESP, 50, function(s) Config.BoxESP = s end)
CreateToggle(EspPage, "Полоска HP", Config.HealthESP, 90, function(s) Config.HealthESP = s end)

-- FOV Круг
local FovCircle = Drawing.new("Circle")
FovCircle.Thickness = 1.5
FovCircle.NumSides = 60
FovCircle.Radius = Config.AimFOV
FovCircle.Color = Config.ESPColor
FovCircle.Visible = false

-- ================= СИСТЕМА SILENT AIM =================
-- Это самая сложная часть. Мы перехватываем обращение игры к Mouse.Hit
local oldIndex
oldIndex = hookmetamethod(game, "__index", function(self, key)
    if not Config.AimEnabled or not Config.SilentAim then
        return oldIndex(self, key)
    end

    -- Если игра запрашивает точку попадания (Hit) или цель (Target)
    if self == Mouse and (key == "Hit" or key == "Target") then
        local target = getClosestTarget()
        if target then
            -- Возвращаем CFrame врага, как будто мы навели на него
            if key == "Hit" then
                return CFrame.new(target.Position)
            else
                return target
            end
        end
    end
    return oldIndex(self, key)
end)

-- ================= ЛОГИКА ЦЕЛИ =================
function getClosestTarget()
    local closest = nil
    local shortestDistance = Config.AimFOV
    local screenCenter = Camera.ViewportSize / 2

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            -- Проверка на тиммейтов
            if not Config.TeamCheck or player.Team ~= LocalPlayer.Team then
                local part = player.Character:FindFirstChild(Config.AimPart)
                if part then
                    -- Предсказание движения (Velocity)
                    local velocity = part.AssemblyLinearVelocity
                    local distance = (Camera.CFrame.Position - part.Position).Magnitude
                    local predictedPos = part.Position + (velocity * (Config.Prediction * (distance / 100)))

                    local screenPos, onScreen = Camera:WorldToViewportPoint(predictedPos)
                    
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                        if dist < shortestDistance then
                            shortestDistance = dist
                            closest = part
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- ================= DRAWING ESP (ВХ ЧЕРЕЗ РИСОВАНИЕ) =================
local ESP_Drawings = {}

local function CreateDrawingESP(player)
    if not hasDrawing or player == LocalPlayer then return end
    
    ESP_Drawings[player] = {
        Box = Drawing.new("Square"),
        HealthBar = Drawing.new("Line"),
        HealthBg = Drawing.new("Line"),
        Name = Drawing.new("Text")
    }
    
    ESP_Drawings[player].Box.Thickness = 1
    ESP_Drawings[player].Box.Color = Config.ESPColor
    ESP_Drawings[player].Box.Filled = false
    
    ESP_Drawings[player].HealthBar.Thickness = 2
    ESP_Drawings[player].HealthBar.Color = Color3.fromRGB(0, 255, 0)
    
    ESP_Drawings[player].HealthBg.Thickness = 2
    ESP_Drawings[player].HealthBg.Color = Color3.fromRGB(0, 0, 0)
    
    ESP_Drawings[player].Name.Size = 14
    ESP_Drawings[player].Name.Center = true
    ESP_Drawings[player].Name.Outline = true
    ESP_Drawings[player].Name.Color = Color3.fromRGB(255, 255, 255)
end

local function RemoveDrawingESP(player)
    if ESP_Drawings[player] then
        for _, drawing in pairs(ESP_Drawings[player]) do
            drawing:Remove()
        end
        ESP_Drawings[player] = nil
    end
end

-- ================= ОСНОВНОЙ ЦИКЛ =================
RunService.RenderStepped:Connect(function()
    -- FOV Круг
    if Config.AimEnabled and not Config.SilentAim and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        FovCircle.Visible = true
        FovCircle.Position = UserInputService:GetMouseLocation()
    else
        FovCircle.Visible = false
    end

    -- Обычный Аимбот (если Silent Aim выключен)
    if Config.AimEnabled and not Config.SilentAim and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestTarget()
        if target then
            local targetPos = Camera:WorldToViewportPoint(target.Position)
            local center = Camera.ViewportSize / 2
            local deltaX = targetPos.X - center.X
            local deltaY = targetPos.Y - (center.Y - 36)
            if mousemoverel then
                mousemoverel(deltaX * 0.5, deltaY * 0.5) -- Плавность 0.5
            end
        end
    end

    -- Отрисовка ESP
    for player, drawings in pairs(ESP_Drawings) do
        if Config.ESPEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local hrp = player.Character.HumanoidRootPart
            local head = player.Character:FindFirstChild("Head")
            local humanoid = player.Character.Humanoid
            
            if head then
                -- Получаем координаты на экране
                local headPos, onScreen = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                local rootPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                
                if onScreen then
                    -- Вычисляем размеры бокса
                    local height = math.abs(headPos.Y - rootPos.Y)
                    local width = height / 2
                    
                    -- Рисуем Бокс
                    if Config.BoxESP then
                        drawings.Box.Visible = true
                        drawings.Box.Size = Vector2.new(width, height)
                        drawings.Box.Position = Vector2.new(headPos.X - width/2, headPos.Y)
                    else
                        drawings.Box.Visible = false
                    end
                    
                    -- Рисуем Здоровье
                    if Config.HealthESP then
                        drawings.HealthBar.Visible = true
                        drawings.HealthBg.Visible = true
                        local hpPercent = humanoid.Health / humanoid.MaxHealth
                        local barHeight = height * hpPercent
                        
                        drawings.HealthBg.From = Vector2.new(headPos.X - width/2 - 5, headPos.Y)
                        drawings.HealthBg.To = Vector2.new(headPos.X - width/2 - 5, headPos.Y + height)
                        
                        drawings.HealthBar.From = Vector2.new(headPos.X - width/2 - 5, headPos.Y + (height - barHeight))
                        drawings.HealthBar.To = Vector2.new(headPos.X - width/2 - 5, headPos.Y + height)
                        
                        -- Меняем цвет от зеленого к красному
                        drawings.HealthBar.Color = Color3.fromRGB(255 * (1 - hpPercent), 255 * hpPercent, 0)
                    else
                        drawings.HealthBar.Visible = false
                        drawings.HealthBg.Visible = false
                    end

                    -- Имя и Дистанция
                    drawings.Name.Visible = true
                    local dist = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude)
                    drawings.Name.Text = player.Name .. " [" .. dist .. "m]"
                    drawings.Name.Position = Vector2.new(headPos.X, headPos.Y - 20)
                else
                    drawings.Box.Visible = false
                    drawings.HealthBar.Visible = false
                    drawings.HealthBg.Visible = false
                    drawings.Name.Visible = false
                end
            end
        else
            for _, d in pairs(drawings) do d.Visible = false end
        end
    end
end)

-- ================= ИВЕНТЫ =================
for _, player in ipairs(Players:GetPlayers()) do
    CreateDrawingESP(player)
    player.CharacterAdded:Connect(function() task.wait(1) CreateDrawingESP(player) end)
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function() task.wait(1) CreateDrawingESP(player) end)
end)

Players.PlayerRemoving:Connect(RemoveDrawingESP)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

print("[Sp3ar v2] Загружен. Silent Aim активен. Меню: Right Shift.")
