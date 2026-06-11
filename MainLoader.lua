local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

if CoreGui:FindFirstChild("WonderUI") then
    CoreGui.WonderUI:Destroy()
end

local CONFIG = {
    PlayerColor = Color3.fromRGB(255, 255, 255),
    ItemColor = Color3.fromRGB(0, 255, 150),
    TextColor = Color3.fromRGB(255, 255, 255)
}

local THEME = {
    MainBg = Color3.fromRGB(15, 15, 15),
    SidebarBg = Color3.fromRGB(10, 10, 10),
    Border = Color3.fromRGB(35, 35, 35),
    BtnBg = Color3.fromRGB(20, 20, 20),
    BtnHover = Color3.fromRGB(30, 30, 30),
    BtnActive = Color3.fromRGB(120, 80, 255),
    TextIdle = Color3.fromRGB(140, 140, 140),
    TextActive = Color3.fromRGB(255, 255, 255)
}

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "WonderUI"
ScreenGui.ResetOnSpawn = false

local NotifyLabel = Instance.new("TextLabel", ScreenGui)
NotifyLabel.Size = UDim2.new(0, 300, 0, 40); NotifyLabel.Position = UDim2.new(0.5, -150, 0.8, 0)
NotifyLabel.BackgroundColor3 = THEME.SidebarBg; NotifyLabel.BackgroundTransparency = 0.1
NotifyLabel.TextColor3 = THEME.TextActive; NotifyLabel.Font = Enum.Font.GothamMedium; NotifyLabel.TextSize = 14
NotifyLabel.Visible = false; NotifyLabel.ZIndex = 100; Instance.new("UICorner", NotifyLabel).CornerRadius = UDim.new(0, 6)
local NotifyStroke = Instance.new("UIStroke", NotifyLabel); NotifyStroke.Color = THEME.Border; NotifyStroke.Thickness = 1

local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 45, 0, 45); ToggleBtn.Position = UDim2.new(0.02, 0, 0.05, 0)
ToggleBtn.BackgroundColor3 = THEME.SidebarBg; ToggleBtn.Text = "W"; ToggleBtn.TextColor3 = THEME.BtnActive
ToggleBtn.Font = Enum.Font.GothamBold; ToggleBtn.TextSize = 18; ToggleBtn.BorderSizePixel = 0; ToggleBtn.Active = true; ToggleBtn.Draggable = true
ToggleBtn.ZIndex = 100; Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
local ToggleStroke = Instance.new("UIStroke", ToggleBtn); ToggleStroke.Color = THEME.BtnActive; ToggleStroke.Thickness = 1.5

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 450, 0, 300); Frame.Position = UDim2.new(0.1, 0, 0.1, 0)
Frame.BackgroundColor3 = THEME.MainBg; Frame.BorderSizePixel = 0; Frame.Visible = false; Frame.ZIndex = 1; Frame.Active = true
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
local FrameStroke = Instance.new("UIStroke", Frame); FrameStroke.Color = THEME.Border; FrameStroke.Thickness = 1

local Sidebar = Instance.new("Frame", Frame)
Sidebar.Size = UDim2.new(0, 130, 1, 0); Sidebar.BackgroundColor3 = THEME.SidebarBg; Sidebar.BorderSizePixel = 0; Sidebar.ZIndex = 2
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local HideCorner = Instance.new("Frame", Sidebar)
HideCorner.Size = UDim2.new(0, 6, 1, 0); HideCorner.Position = UDim2.new(1, -6, 0, 0); HideCorner.BackgroundColor3 = THEME.SidebarBg; HideCorner.BorderSizePixel = 0; HideCorner.ZIndex = 2

local SidebarLine = Instance.new("Frame", Sidebar)
SidebarLine.Size = UDim2.new(0, 1, 1, 0); SidebarLine.Position = UDim2.new(1, 0, 0, 0); SidebarLine.BackgroundColor3 = THEME.Border; SidebarLine.BorderSizePixel = 0; SidebarLine.ZIndex = 3

local Title = Instance.new("TextLabel", Sidebar)
Title.Size = UDim2.new(1, 0, 0, 50); Title.Text = "WONDER"; Title.TextColor3 = THEME.TextActive
Title.Font = Enum.Font.GothamBold; Title.TextSize = 16; Title.BackgroundTransparency = 1; Title.ZIndex = 3

local TabContainer = Instance.new("Frame", Sidebar)
TabContainer.Size = UDim2.new(1, 0, 1, -60); TabContainer.Position = UDim2.new(0, 0, 0, 50); TabContainer.BackgroundTransparency = 1; TabContainer.ZIndex = 3
local TabListLayout = Instance.new("UIListLayout", TabContainer)
TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder; TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center; TabListLayout.Padding = UDim.new(0, 5)

local ContentArea = Instance.new("Frame", Frame)
ContentArea.Size = UDim2.new(1, -135, 1, -20); ContentArea.Position = UDim2.new(0, 135, 0, 10); ContentArea.BackgroundTransparency = 1; ContentArea.ZIndex = 2

local Tabs = {}
local TabFrames = {}

local function createTab(name, id)
    local TabBtn = Instance.new("TextButton", TabContainer)
    TabBtn.Size = UDim2.new(0.85, 0, 0, 35); TabBtn.BackgroundColor3 = THEME.SidebarBg; TabBtn.Text = name; TabBtn.TextColor3 = THEME.TextIdle
    TabBtn.Font = Enum.Font.GothamMedium; TabBtn.TextSize = 14; TabBtn.BorderSizePixel = 0; TabBtn.LayoutOrder = id; TabBtn.ZIndex = 4
    Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 4)
    
    local TabFrame = Instance.new("Frame", ContentArea)
    TabFrame.Size = UDim2.new(1, -20, 1, -20); TabFrame.Position = UDim2.new(0, 10, 0, 10); TabFrame.BackgroundTransparency = 1; TabFrame.Visible = false
    local FrameListLayout = Instance.new("UIListLayout", TabFrame)
    FrameListLayout.SortOrder = Enum.SortOrder.LayoutOrder; FrameListLayout.Padding = UDim.new(0, 8)
    
    Tabs[id] = TabBtn
    TabFrames[id] = TabFrame
    
    TabBtn.MouseButton1Click:Connect(function()
        for i, f in pairs(TabFrames) do f.Visible = (i == id) end
        for i, b in pairs(Tabs) do 
            if i == id then
                b.TextColor3 = THEME.BtnActive
                b.BackgroundColor3 = THEME.BtnHover
            else
                b.TextColor3 = THEME.TextIdle
                b.BackgroundColor3 = THEME.SidebarBg
            end
        end
    end)
    
    return TabFrame
end

local function createContentButton(name, parent, isToggle)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(1, 0, 0, 38); btn.BackgroundColor3 = THEME.BtnBg; btn.Text = "  " .. name; btn.TextColor3 = THEME.TextIdle
    btn.Font = Enum.Font.GothamMedium; btn.TextSize = 13; btn.BorderSizePixel = 0; btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    local stroke = Instance.new("UIStroke", btn); stroke.Color = THEME.Border; stroke.Thickness = 1
    
    if isToggle then
        local indicator = Instance.new("Frame", btn)
        indicator.Name = "Indicator"
        indicator.Size = UDim2.new(0, 10, 0, 10); indicator.Position = UDim2.new(1, -20, 0.5, -5); indicator.BackgroundColor3 = THEME.Border; indicator.BorderSizePixel = 0
        Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)
    end
    
    return btn
end

local VisualTab = createTab("Visuals", 1)
local CombatTab = createTab("Combat", 2)
local MiscTab = createTab("Misc", 3)
local SettingsTab = createTab("Settings", 4)

local ESPItemBtn = createContentButton("ESP Items", VisualTab, true)
local ESPPlayerBtn = createContentButton("ESP Players", VisualTab, true)
local FullbrightBtn = createContentButton("Fullbright", VisualTab, true)

local SilentBtn = createContentButton("Silent Aim", CombatTab, true)

local TPBtn = createContentButton("TP to Item", MiscTab, false)
local AntiRagdollBtn = createContentButton("Anti-Ragdoll", MiscTab, true)

local ColorCycleBtn = createContentButton("Cycle ESP Color", SettingsTab, false)
local HotkeyInfoBtn = createContentButton("Menu Key: [Ctrl]", SettingsTab, false)

local function MakeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    local function update(input)
        local delta = input.Position - dragStart
        gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = gui.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end

MakeDraggable(Frame)

ToggleBtn.MouseButton1Click:Connect(function() Frame.Visible = not Frame.Visible end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and (input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.RightControl) then
        Frame.Visible = not Frame.Visible
    end
end)

local espItemsAtivo, espPlayersAtivo, silentAimAtivo, fullbrightAtivo, antiRagdollAtivo = false, false, false, false, false

local function showNotify(text)
    NotifyLabel.Text = text; NotifyLabel.Visible = true
    task.wait(2); NotifyLabel.Visible = false
end

local function updateToggleVisual(btn, active)
    local stroke = btn:FindFirstChild("UIStroke")
    local indicator = btn:FindFirstChild("Indicator")
    if active then
        btn.TextColor3 = THEME.TextActive; if stroke then stroke.Color = THEME.BtnActive end
        if indicator then indicator.BackgroundColor3 = THEME.BtnActive end
    else
        btn.TextColor3 = THEME.TextIdle; if stroke then stroke.Color = THEME.Border end
        if indicator then indicator.BackgroundColor3 = THEME.Border end
    end
end

ColorCycleBtn.MouseButton1Click:Connect(function()
    CONFIG.PlayerColor = Color3.new(math.random(), math.random(), math.random())
    ColorCycleBtn.TextColor3 = CONFIG.PlayerColor
end)

local originalLighting = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows
}

FullbrightBtn.MouseButton1Click:Connect(function()
    fullbrightAtivo = not fullbrightAtivo
    updateToggleVisual(FullbrightBtn, fullbrightAtivo)
    
    if fullbrightAtivo then
        Lighting.Ambient = Color3.new(1, 1, 1)
        Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    else
        Lighting.Ambient = originalLighting.Ambient
        Lighting.OutdoorAmbient = originalLighting.OutdoorAmbient
        Lighting.Brightness = originalLighting.Brightness
        Lighting.ClockTime = originalLighting.ClockTime
        Lighting.FogEnd = originalLighting.FogEnd
        Lighting.GlobalShadows = originalLighting.GlobalShadows
    end
end)

Lighting.Changed:Connect(function()
    if fullbrightAtivo then
        Lighting.Ambient = Color3.new(1, 1, 1)
        Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    end
end)

AntiRagdollBtn.MouseButton1Click:Connect(function()
    antiRagdollAtivo = not antiRagdollAtivo
    updateToggleVisual(AntiRagdollBtn, antiRagdollAtivo)
end)

local function getClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local hum = player.Character:FindFirstChild("Humanoid")
            if root and hum and hum.Health > 0 then
                local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
                if onScreen then
                    local distance = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                    if distance < shortestDistance then
                        shortestDistance = distance; closestPlayer = root
                    end
                end
            end
        end
    end
    return closestPlayer
end

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local args = {...}
    local method = getnamecallmethod()
    
    if silentAimAtivo and method == "FireServer" and self.Name == "StartFiringLaser" then
        local target = getClosestPlayer()
        if target then
            for i = 1, #args do
                if typeof(args[i]) == "Vector3" then
                    args[i] = target.Position
                elseif typeof(args[i]) == "CFrame" then
                    args[i] = CFrame.new(Camera.CFrame.Position, target.Position)
                end
            end
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)
setreadonly(mt, true)

SilentBtn.MouseButton1Click:Connect(function()
    silentAimAtivo = not silentAimAtivo
    updateToggleVisual(SilentBtn, silentAimAtivo)
end)

local function createESP(target, isPlayer, color)
    local box = Drawing.new("Square"); box.Visible = false; box.Color = color; box.Thickness = 1.5; box.Filled = false
    local txt = Drawing.new("Text"); txt.Visible = false; txt.Color = CONFIG.TextColor; txt.Size = 14; txt.Center = true
    txt.Outline = true; txt.OutlineColor = Color3.fromRGB(0, 0, 0)
    local healthBar = Drawing.new("Line"); healthBar.Visible = false; healthBar.Color = Color3.fromRGB(0, 255, 0); healthBar.Thickness = 2
    
    local conn
    conn = RunService.RenderStepped:Connect(function()
        local active = (isPlayer and espPlayersAtivo) or (not isPlayer and espItemsAtivo)
        box.Color = isPlayer and CONFIG.PlayerColor or CONFIG.ItemColor
        if not active or not target or not target.Parent or (isPlayer and not target:FindFirstChild("HumanoidRootPart")) then 
            box:Remove(); txt:Remove(); healthBar:Remove(); conn:Disconnect(); return 
        end
        local pos, onScreen = Camera:WorldToViewportPoint(target:GetPivot().Position)
        if onScreen then
            local dist = (Camera.CFrame.Position - target:GetPivot().Position).Magnitude
            box.Size = Vector2.new(50, 80); box.Position = Vector2.new(pos.X - 25, pos.Y - 40); box.Visible = true
            txt.Position = Vector2.new(pos.X, pos.Y - 60); txt.Text = (isPlayer and target.Name or "Composto V") .. " ["..math.floor(dist).."m]"; txt.Visible = true
            if isPlayer then
                local hum = target:FindFirstChild("Humanoid")
                if hum then
                    local hpPercent = hum.Health / hum.MaxHealth
                    healthBar.From = Vector2.new(pos.X - 30, pos.Y + 40); healthBar.To = Vector2.new(pos.X - 30, pos.Y + 40 - (hpPercent * 80)); healthBar.Visible = true
                end
            end
        else box.Visible = false; txt.Visible = false; healthBar.Visible = false end
    end)
end

local function createItemESP(target, color)
    local symbol = Drawing.new("Text")
    symbol.Visible = false; symbol.Color = color; symbol.Size = 28; symbol.Center = true
    symbol.Text = "◈"; symbol.Outline = true; symbol.OutlineColor = Color3.fromRGB(0, 0, 0)
    
    local txt = Drawing.new("Text")
    txt.Visible = false; txt.Color = CONFIG.TextColor; txt.Size = 14; txt.Center = true
    txt.Outline = true; txt.OutlineColor = Color3.fromRGB(0, 0, 0)
    
    local conn
    conn = RunService.RenderStepped:Connect(function()
        if not espItemsAtivo or not target or not target.Parent then 
            symbol:Remove(); txt:Remove(); conn:Disconnect(); return 
        end
        
        local pos, onScreen = Camera:WorldToViewportPoint(target:GetPivot().Position)
        if onScreen then
            local dist = (Camera.CFrame.Position - target:GetPivot().Position).Magnitude
            symbol.Position = Vector2.new(pos.X, pos.Y - 5); symbol.Visible = true
            txt.Position = Vector2.new(pos.X, pos.Y + 20); txt.Text = "COMP. V " .. math.floor(dist) .. "M"; txt.Visible = true
        else
            symbol.Visible = false; txt.Visible = false
        end
    end)
end

task.spawn(function()
    while task.wait(0.5) do
        if espItemsAtivo then
            local folder = workspace:FindFirstChild("_TempVPickups")
            if folder then
                for _, v in pairs(folder:GetChildren()) do
                    if v.Name == "TempVPickup" and not v:FindFirstChild("ESP_Tag") then
                        Instance.new("BoolValue", v).Name = "ESP_Tag"
                        createItemESP(v, CONFIG.ItemColor) 
                    end
                end
            end
        end
        
        if espPlayersAtivo then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and not p.Character:FindFirstChild("ESP_Tag") then
                    Instance.new("BoolValue", p.Character).Name = "ESP_Tag"
                    createESP(p.Character, true, CONFIG.PlayerColor) 
                end
            end
        end
        
        if antiRagdollAtivo and LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
            if hum then
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                if hum:GetState() == Enum.HumanoidStateType.Ragdoll or hum:GetState() == Enum.HumanoidStateType.FallingDown then
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end
        end
    end
end)

ESPPlayerBtn.MouseButton1Click:Connect(function()
    espPlayersAtivo = not espPlayersAtivo
    updateToggleVisual(ESPPlayerBtn, espPlayersAtivo)
    if not espPlayersAtivo then for _, p in pairs(Players:GetPlayers()) do if p.Character then local t = p.Character:FindFirstChild("ESP_Tag") if t then t:Destroy() end end end end
end)

ESPItemBtn.MouseButton1Click:Connect(function()
    espItemsAtivo = not espItemsAtivo
    updateToggleVisual(ESPItemBtn, espItemsAtivo)
    if not espItemsAtivo then local f = workspace:FindFirstChild("_TempVPickups") if f then for _, v in pairs(f:GetChildren()) do local t = v:FindFirstChild("ESP_Tag") if t then t:Destroy() end end end end
end)

TPBtn.MouseButton1Click:Connect(function() 
    local item = workspace:FindFirstChild("TempVPickup", true) 
    if item and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local char = LocalPlayer.Character
        local root = char.HumanoidRootPart
        local hum = char:FindFirstChild("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Physics) end
        root.CFrame = item:GetPivot() * CFrame.new(0, 2, 0)
        task.wait(0.1)
        if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
    else
        showNotify("Composto V não spawnado")
    end
end)

for i, f in pairs(TabFrames) do f.Visible = (i == 1) end
Tabs[1].TextColor3 = THEME.BtnActive
Tabs[1].BackgroundColor3 = THEME.BtnHover
