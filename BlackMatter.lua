-- BLACK MATTER SINGULARITY V2 | Cliente con envoltorio loadstring
-- Pega este archivo completo en un entorno de prueba de TU experiencia.
-- Nota: loadstring/game:HttpGet/getgenv son funciones dependientes del executor,
-- no LuaU estándar para LocalScripts. El formato no es universal entre executors.
-- Este panel es cliente: los poderes reales deben ejecutarse y validarse en TU servidor.
-- Los botones que llaman BMSV2_Remote requieren un RemoteEvent y Script servidor
-- de tu propio juego; sin ellos, esas acciones no funcionarán.

getgenv().BLACK_MATTER_SINGULARITY_V2 = getgenv().BLACK_MATTER_SINGULARITY_V2 or {}
local BMS = getgenv().BLACK_MATTER_SINGULARITY_V2
if BMS.Running then
    warn("BLACK MATTER SINGULARITY V2 ya está iniciado")
    return
end
BMS.Running = true

loadstring([[


-- BLACK MATTER SINGULARITY V2
-- LocalScript: StarterPlayer > StarterPlayerScripts
-- Panel UI para tu propia experiencia Roblox. Los poderes reales deben validarse en servidor.
-- Replace placeholder image asset IDs with images uploaded to Roblox.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local remote = ReplicatedStorage:WaitForChild("BMSV2_Remote")

local ACCESS_KEY = "catriel-void-12320225" -- Client-side key is NOT secure.
local BLACK_HOLE_IMAGE = "rbxassetid://0"
local SPACE_BACKGROUND = "rbxassetid://0"
local AVATAR_IMAGE = "rbxassetid://0"
local MARTIAN_CAT_IMAGE = "rbxassetid://0"

local orange = Color3.fromRGB(255, 125, 25)
local panelBlack = Color3.fromRGB(12, 10, 16)
local softBlack = Color3.fromRGB(24, 22, 29)
local white = Color3.fromRGB(240, 240, 247)
local gray = Color3.fromRGB(160, 160, 175)

local gui = Instance.new("ScreenGui")
gui.Name = "BlackMatterSingularityV2"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 20
gui.Parent = playerGui

-- Black-hole launcher button
local launcher = Instance.new("ImageButton")
launcher.Name = "SingularityLauncher"
launcher.Size = UDim2.fromOffset(58, 58)
launcher.Position = UDim2.new(0, 16, 0.52, -29)
launcher.BackgroundColor3 = panelBlack
launcher.Image = BLACK_HOLE_IMAGE
launcher.ScaleType = Enum.ScaleType.Crop
launcher.Parent = gui
Instance.new("UICorner", launcher).CornerRadius = UDim.new(0, 18)
local launcherStroke = Instance.new("UIStroke", launcher)
launcherStroke.Color = orange
launcherStroke.Thickness = 2

-- Main window
local window = Instance.new("Frame")
window.Name = "MainWindow"
window.Size = UDim2.new(0.84, 0, 0.76, 0)
window.Position = UDim2.new(0.08, 0, 0.12, 0)
window.BackgroundColor3 = panelBlack
window.BackgroundTransparency = 0.06
window.Visible = false
window.Parent = gui
Instance.new("UICorner", window).CornerRadius = UDim.new(0, 20)
local windowStroke = Instance.new("UIStroke", window)
windowStroke.Color = orange
windowStroke.Thickness = 2

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(300, 300)
sizeConstraint.MaxSize = Vector2.new(900, 650)
sizeConstraint.Parent = window

local bg = Instance.new("ImageLabel")
bg.Name = "SpaceBackground"
bg.Size = UDim2.fromScale(1, 1)
bg.BackgroundTransparency = 1
bg.Image = SPACE_BACKGROUND
bg.ImageTransparency = 0.48
bg.ScaleType = Enum.ScaleType.Crop
bg.Parent = window
Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 20)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 66)
header.BackgroundColor3 = Color3.fromRGB(7, 7, 12)
header.BackgroundTransparency = 0.12
header.Parent = window
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 20)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -120, 1, 0)
title.Position = UDim2.fromOffset(18, 0)
title.BackgroundTransparency = 1
title.Text = "BLACK MATTER  |  SINGULARITY V2"
title.TextColor3 = orange
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(42, 38)
minimize.Position = UDim2.new(1, -98, 0, 14)
minimize.Text = "—"
minimize.TextColor3 = orange
minimize.BackgroundColor3 = softBlack
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 22
minimize.Parent = header
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 10)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(42, 38)
close.Position = UDim2.new(1, -50, 0, 14)
close.Text = "×"
close.TextColor3 = orange
close.BackgroundColor3 = softBlack
close.Font = Enum.Font.GothamBold
close.TextSize = 25
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 10)

-- Player avatar + username section
local left = Instance.new("Frame")
left.Size = UDim2.new(0, 170, 1, -80)
left.Position = UDim2.fromOffset(12, 72)
left.BackgroundColor3 = Color3.fromRGB(9, 8, 13)
left.BackgroundTransparency = 0.12
left.Parent = window
Instance.new("UICorner", left).CornerRadius = UDim.new(0, 15)

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.fromOffset(90, 90)
avatar.Position = UDim2.new(0.5, -45, 0, 12)
avatar.BackgroundColor3 = softBlack
avatar.Image = AVATAR_IMAGE
avatar.Parent = left
Instance.new("UICorner", avatar).CornerRadius = UDim.new(0, 18)
local avStroke = Instance.new("UIStroke", avatar)
avStroke.Color = orange
avStroke.Thickness = 1.5

local userName = Instance.new("TextLabel")
userName.Size = UDim2.new(1, -12, 0, 30)
userName.Position = UDim2.fromOffset(6, 108)
userName.BackgroundTransparency = 1
userName.Text = player.Name
userName.TextColor3 = white
userName.Font = Enum.Font.GothamBold
userName.TextScaled = true
userName.Parent = left

local cat = Instance.new("ImageLabel")
cat.Name = "MartianCat"
cat.Size = UDim2.fromOffset(58, 58)
cat.Position = UDim2.new(1, -66, 1, -66)
cat.BackgroundTransparency = 1
cat.Image = MARTIAN_CAT_IMAGE
cat.ScaleType = Enum.ScaleType.Fit
cat.Parent = window

-- Vertical category buttons
local tabHolder = Instance.new("Frame")
tabHolder.Size = UDim2.new(1, -12, 1, -152)
tabHolder.Position = UDim2.fromOffset(6, 148)
tabHolder.BackgroundTransparency = 1
tabHolder.Parent = left

local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding = UDim.new(0, 7)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabHolder

-- Option panel
local content = Instance.new("ScrollingFrame")
content.Name = "Options"
content.Size = UDim2.new(1, -198, 1, -82)
content.Position = UDim2.fromOffset(190, 72)
content.BackgroundColor3 = Color3.fromRGB(9, 8, 13)
content.BackgroundTransparency = 0.12
content.BorderSizePixel = 0
content.ScrollBarThickness = 5
content.ScrollBarImageColor3 = orange
content.CanvasSize = UDim2.fromOffset(0, 0)
content.Parent = window
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 15)

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = content
list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 15)
end)

local tabs = {
    ["Combate"] = {
        {"Aimbot NPC", "AimbotNPC"},
        {"Rage mode (NPC)", "RageNPC"},
        {"Auto Katana", "AutoKatana"},
        {"7 disparos por tiro (demo)", "SevenShots"},
        {"Balas infinitas (demo)", "InfiniteAmmo"},
        {"Disparos atraviesan paredes (demo)", "WallShots"},
        {"Katana no refleja (demo)", "NoReflect"},
    },
    ["Movimiento"] = {
        {"Velocidad extrema", "SuperSpeed"},
        {"Noclip (modo creativo)", "Noclip"},
        {"Vuelo (modo creativo)", "Fly"},
        {"Salto infinito", "InfiniteJump"},
        {"Teletransporte a NPC", "TeleportNPC"},
        {"Flotar sobre NPC", "HoverNPC"},
    },
    ["Visuales"] = {
        {"ESP de NPC", "ESP"},
        {"Texturas simplificadas", "FlatTextures"},
        {"Invisibilidad (propia experiencia)", "Invisible"},
    },
    ["Exploits"] = {
        {"God Mode", "GodMode"},
        {"Desbloquear cosméticos de prueba", "UnlockTestCosmetics"},
    },
    ["Misc"] = {
        {"Cerrar menú", "CloseMenu"},
    }
}

local function clearOptions()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("GuiObject") and child ~= list then
            child:Destroy()
        end
    end
end

local function makeOption(label, actionName)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -12, 0, 54)
    row.BackgroundColor3 = softBlack
    row.Parent = content
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", row)
    stroke.Color = Color3.fromRGB(70, 48, 38)
    stroke.Thickness = 1

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, -92, 1, 0)
    text.Position = UDim2.fromOffset(12, 0)
    text.BackgroundTransparency = 1
    text.Text = label
    text.TextColor3 = white
    text.Font = Enum.Font.GothamMedium
    text.TextSize = 15
    text.TextWrapped = true
    text.TextXAlignment = Enum.TextXAlignment.Left
    text.Parent = row

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(62, 30)
    button.Position = UDim2.new(1, -74, 0.5, -15)
    button.BackgroundColor3 = Color3.fromRGB(55, 53, 60)
    button.Text = "OFF"
    button.TextColor3 = white
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = row
    Instance.new("UICorner", button).CornerRadius = UDim.new(1, 0)

    local enabled = false
    button.Activated:Connect(function()
        enabled = not enabled
        button.Text = enabled and "ON" or "OFF"
        button.BackgroundColor3 = enabled and orange or Color3.fromRGB(55, 53, 60)
        remote:FireServer(actionName, enabled)
    end)
end

local function showTab(tabName)
    clearOptions()
    for _, item in ipairs(tabs[tabName] or {}) do
        makeOption(item[1], item[2])
    end
end

for index, tabName in ipairs({"Combate", "Movimiento", "Visuales", "Exploits", "Misc"}) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 42)
    button.BackgroundColor3 = tabName == "Combate" and orange or softBlack
    button.Text = tabName
    button.TextColor3 = white
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.LayoutOrder = index
    button.Parent = tabHolder
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)
    button.Activated:Connect(function()
        showTab(tabName)
    end)
end

showTab("Combate")

-- Access screen
local access = Instance.new("Frame")
access.Name = "AccessScreen"
access.Size = UDim2.new(0.78, 0, 0.52, 0)
access.Position = UDim2.new(0.11, 0, 0.24, 0)
access.BackgroundColor3 = panelBlack
access.Parent = gui
Instance.new("UICorner", access).CornerRadius = UDim.new(0, 18)
local accessStroke = Instance.new("UIStroke", access)
accessStroke.Color = orange
accessStroke.Thickness = 2

local accessTitle = Instance.new("TextLabel")
accessTitle.Size = UDim2.new(1, -20, 0, 50)
accessTitle.Position = UDim2.fromOffset(10, 10)
accessTitle.BackgroundTransparency = 1
accessTitle.Text = "ACCESO RESTRINGIDO"
accessTitle.TextColor3 = orange
accessTitle.Font = Enum.Font.GothamBlack
accessTitle.TextScaled = true
accessTitle.Parent = access

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.88, 0, 0, 48)
keyBox.Position = UDim2.new(0.06, 0, 0, 72)
keyBox.BackgroundColor3 = softBlack
keyBox.PlaceholderText = "Ingresa la llave..."
keyBox.Text = ""
keyBox.TextColor3 = white
keyBox.PlaceholderColor3 = gray
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 16
keyBox.ClearTextOnFocus = false
keyBox.Parent = access
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 10)
local keyStroke = Instance.new("UIStroke", keyBox)
keyStroke.Color = orange
keyStroke.Thickness = 1.5

local confirm = Instance.new("TextButton")
confirm.Size = UDim2.new(0.6, 0, 0, 48)
confirm.Position = UDim2.new(0.2, 0, 0, 134)
confirm.BackgroundColor3 = orange
confirm.Text = "CONFIRMAR"
confirm.TextColor3 = panelBlack
confirm.Font = Enum.Font.GothamBlack
confirm.TextSize = 16
confirm.Parent = access
Instance.new("UICorner", confirm).CornerRadius = UDim.new(0, 10)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 35)
status.Position = UDim2.fromOffset(10, 190)
status.BackgroundTransparency = 1
status.Text = "BLACK MATTER // V2"
status.TextColor3 = gray
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.Parent = access

local unlocked = false
local function tryUnlock()
    if keyBox.Text == ACCESS_KEY then
        unlocked = true
        access.Visible = false
        window.Visible = true
        remote:FireServer("GodMode", true)
        status.Text = "ACCESO AUTORIZADO"
    else
        status.Text = "CLAVE INCORRECTA"
        keyBox.Text = ""
    end
end

confirm.Activated:Connect(tryUnlock)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        tryUnlock()
    end
end)

launcher.Activated:Connect(function()
    if unlocked then
        window.Visible = not window.Visible
        remote:FireServer("GodMode", window.Visible)
    else
        access.Visible = true
    end
end)

minimize.Activated:Connect(function()
    window.Visible = false
end)

close.Activated:Connect(function()
    window.Visible = false
    access.Visible = false
end)

-- Drag window by its header, using mouse or touchscreen.
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = window.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        window.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)


======================================================================


]])()
