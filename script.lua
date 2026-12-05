-- Sp3arParvus v3.0 [MAXIMUM RAGE EDITION] - RU Version
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Проверки
local hasHook = pcall(function() return hookmetamethod end)
local hasDrawing = pcall(function() return Drawing.new("Square") end)

local Config = {
    RageEnabled = true,
    AimFOV = 360,           -- Радиус аима (360 = пофиг куда смотреть)
    TargetPart = "Head",    -- Всегда в голову
    TeamCheck = true,
    Wallbang = true,        -- Стрельба через стены
    ESPEnabled = true,
    ESPColor = Color3.fromRGB(255, 50, 50)
}

-- ================= UI МЕНЮ =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Sp3arUI_v3"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 450, 0, 300)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 0, 0)
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 6)

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -20, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Sp3ar v3.0 | RAGE MODE"
TitleText.TextColor3 = Config.ESPColor
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 14
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 120, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Sidebar.Parent = MainFrame

local AimTabBtn = Instance.new("TextButton")
AimTabBtn.Size = UDim2.new(1, -10, 0, 35)
AimTabBtn.Position = UDim2.new(0, 5, 0, 10)
AimTabBtn.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
AimTabBtn.Text = "RAGE Aimbot"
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
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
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

-- Ползунок FOV (Жесткость)
local FovLabel = Instance.new("TextLabel")
FovLabel.Size = UDim2.new(0, 280, 0, 20)
FovLabel.Position = UDim2.new(0, 15, 0, 130)
FovLabel.BackgroundTransparency = 1
FovLabel.Text = "Радиус Аима (FOV): 360 (Весь экран)"
FovLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FovLabel.Font = Enum.Font.Gotham
FovLabel.TextSize = 12
FovLabel.TextXAlignment = Enum.TextXAlignment.Left
FovLabel.Parent = AimPage

CreateToggle(AimPage, "MAX RAGE (Silent Aim)", Config.RageEnabled, 10, function(s) Config.RageEnabled = s end)
CreateToggle(AimPage, "Стрельба через стены", Config.Wallbang, 50, function(s) Config.Wallbang = s end)
CreateToggle(AimPage, "Игнорировать своих", Config.TeamCheck, 90, function(s) Config.TeamCheck = s end)
CreateToggle(EspPage, "Включить ВХ", Config.ESPEnabled, 10, function(s) Config.ESPEnabled = s end)

-- ================= ФУНКЦИЯ ПОИСКА ЦЕЛИ =================
local function getClosestTarget()
    local closest = nil
    local shortestDistance = Config.AimFOV
    local screenCenter = Camera.ViewportSize / 2

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            if not Config.TeamCheck or player.Team ~= LocalPlayer.Team then
                local part = player.Character:FindFirstChild(Config.TargetPart)
                if part then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                    -- Если Wallbang включен, мы плюем на то, видно ли врага на экране (onScreen)
                    if onScreen or Config.Wallbang then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                        -- Если он в радиусе FOV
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

-- ================= СИСТЕМА RAGE (ХУКИ) =================
if hasHook then
    local oldIndex
    oldIndex = hookmetamethod(game, "__index", function(self, key)
        if Config.RageEnabled and (self == Mouse or self == LocalPlayer:GetMouse()) then
            if key == "Hit" or key == "Target" then
                local target = getClosestTarget()
                if target then
                    if key == "Hit" then
                        -- Подсовываем игре координаты головы врага
                        return CFrame.new(target.Position)
                    else
                        -- Подсовываем саму часть тела (Head)
                        return target
                    end
                end
            end
        end
        return oldIndex(self, key)
    end)
end

-- Хук на Рейкасты (пули, которые летят через Workspace)
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if Config.RageEnabled and Config.Wallbang and (method == "Raycast" or method == "FindPartOnRay") then
        local target = getClosestTarget()
        if target then
            -- Если игра пускает луч, мы подменяем его так, чтобы он всегда попадал в голову
            local args = {...}
            if method == "Raycast" then
                -- Возвращаем фейковый рейкаст (попадание в голову)
                return RaycastResult -- (Это заглушка для некоторых игр, работает не везде)
            end
        end
    end
    return oldNamecall(self, ...)
end)

-- ================= DRAWING ESP (ВХ) =================
local ESP_Drawings = {}
local function CreateDrawingESP(player)
    if not hasDrawing or player == LocalPlayer then return end
    ESP_Drawings[player] = {
        Box = Drawing.new("Square"),
        Name = Drawing.new("Text")
    }
    ESP_Drawings[player].Box.Thickness = 1
    ESP_Drawings[player].Box.Color = Config.ESPColor
    ESP_Drawings[player].Box.Filled = false
    ESP_Drawings[player].Name.Size = 14
    ESP_Drawings[player].Name.Center = true
    ESP_Drawings[player].Name.Outline = true
end

local function RemoveDrawingESP(player)
    if ESP_Drawings[player] then
        ESP_Drawings[player].Box:Remove()
        ESP_Drawings[player].Name:Remove()
        ESP_Drawings[player] = nil
    end
end

-- ================= ОСНОВНОЙ ЦИКЛ =================
RunService.RenderStepped:Connect(function()
    -- Отрисовка ВХ
    for player, drawings in pairs(ESP_Drawings) do
        if Config.ESPEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Head") then
            local hrp = player.Character.HumanoidRootPart
            local head = player.Character.Head
            
            local headPos, onScreen = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
            local rootPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
            
            if onScreen then
                local height = math.abs(headPos.Y - rootPos.Y)
                local width = height / 2
                
                drawings.Box.Visible = true
                drawings.Box.Size = Vector2.new(width, height)
                drawings.Box.Position = Vector2.new(headPos.X - width/2, headPos.Y)
                
                drawings.Name.Visible = true
                drawings.Name.Text = player.Name
                drawings.Name.Position = Vector2.new(headPos.X, headPos.Y - 15)
            else
                drawings.Box.Visible = false
                drawings.Name.Visible = false
            end
        elseif drawings then
            drawings.Box.Visible = false
            drawings.Name.Visible = false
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

print("[Sp3ar v3.0] RAGE MODE АКТИВИРОВАН. Осторожно, античит.")
