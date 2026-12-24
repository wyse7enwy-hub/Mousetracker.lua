
--[[
    MOUSE TRACKER PRO
    Roblox Studio - LocalScript
    Não altera a câmera nem movimenta o mouse.
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- =========================================
-- CONFIGURAÇÕES
-- =========================================

local Config = {
    Enabled = true,

    Size = 18,
    Thickness = 3,
    Gap = 5,

    Color = Color3.fromRGB(0, 255, 120),
    Transparency = 0,

    ShowDot = true,
    ShowCircle = false,
    Outline = true,

    ToggleKey = Enum.KeyCode.RightShift,
}

-- =========================================
-- INTERFACE PRINCIPAL
-- =========================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "MouseTrackerPro"
Gui.IgnoreGuiInset = true
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 999
Gui.Parent = PlayerGui

local Tracker = Instance.new("Frame")
Tracker.Name = "Tracker"
Tracker.AnchorPoint = Vector2.new(0.5, 0.5)
Tracker.Size = UDim2.fromOffset(1, 1)
Tracker.BackgroundTransparency = 1
Tracker.Parent = Gui

local function CreatePart(name, size)
    local part = Instance.new("Frame")
    part.Name = name
    part.BorderSizePixel = 0
    part.Size = size
    part.BackgroundColor3 = Config.Color
    part.BackgroundTransparency = Config.Transparency
    part.Parent = Tracker

    return part
end

local Lines = {
    Top = CreatePart("Top", UDim2.fromOffset(3, 18)),
    Bottom = CreatePart("Bottom", UDim2.fromOffset(3, 18)),
    Left = CreatePart("Left", UDim2.fromOffset(18, 3)),
    Right = CreatePart("Right", UDim2.fromOffset(18, 3)),
}

local Dot = CreatePart("CenterDot", UDim2.fromOffset(4, 4))

local Circle = Instance.new("Frame")
Circle.Name = "Circle"
Circle.BackgroundTransparency = 1
Circle.Parent = Tracker

local CircleCorner = Instance.new("UICorner")
CircleCorner.CornerRadius = UDim.new(1, 0)
CircleCorner.Parent = Circle

local CircleStroke = Instance.new("UIStroke")
CircleStroke.Parent = Circle

-- =========================================
-- CONTORNO
-- =========================================

local Outlines = {}

local function AddOutline(part)
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.new(0, 0, 0)
    stroke.Thickness = 1
    stroke.Parent = part
    table.insert(Outlines, stroke)
end

for _, part in pairs(Lines) do
    AddOutline(part)
end

AddOutline(Dot)

-- =========================================
-- ATUALIZAR MIRA
-- =========================================

local function UpdateAppearance()
    local s = Config.Size
    local t = Config.Thickness
    local g = Config.Gap

    Lines.Top.Size = UDim2.fromOffset(t, s)
    Lines.Bottom.Size = UDim2.fromOffset(t, s)
    Lines.Left.Size = UDim2.fromOffset(s, t)
    Lines.Right.Size = UDim2.fromOffset(s, t)

    Lines.Top.Position = UDim2.fromOffset(0, -g - s/2)
    Lines.Bottom.Position = UDim2.fromOffset(0, g + s/2)
    Lines.Left.Position = UDim2.fromOffset(-g - s/2, 0)
    Lines.Right.Position = UDim2.fromOffset(g + s/2, 0)

    for _, part in pairs(Lines) do
        part.AnchorPoint = Vector2.new(0.5, 0.5)
        part.BackgroundColor3 = Config.Color
        part.BackgroundTransparency = Config.Transparency
    end

    Dot.Size = UDim2.fromOffset(t + 1, t + 1)
    Dot.AnchorPoint = Vector2.new(0.5, 0.5)
    Dot.Position = UDim2.fromOffset(0, 0)
    Dot.Visible = Config.ShowDot
    Dot.BackgroundColor3 = Config.Color
    Dot.BackgroundTransparency = Config.Transparency

    Circle.Size = UDim2.fromOffset(s * 2 + g * 2, s * 2 + g * 2)
    Circle.AnchorPoint = Vector2.new(0.5, 0.5)
    Circle.Position = UDim2.fromOffset(0, 0)
    Circle.Visible = Config.ShowCircle

    CircleStroke.Color = Config.Color
    CircleStroke.Thickness = t
    CircleStroke.Transparency = Config.Transparency

    for _, outline in pairs(Outlines) do
        outline.Enabled = Config.Outline
    end
end

-- =========================================
-- PAINEL DE CONFIGURAÇÃO
-- =========================================

local Panel = Instance.new("Frame")
Panel.Name = "Settings"
Panel.Size = UDim2.fromOffset(245, 340)
Panel.Position = UDim2.new(0, 20, 0.5, -170)
Panel.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
Panel.BorderSizePixel = 0
Panel.Parent = Gui

local PanelCorner = Instance.new("UICorner")
PanelCorner.CornerRadius = UDim.new(0, 10)
PanelCorner.Parent = Panel

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 42)
Title.BackgroundTransparency = 1
Title.Text = "MOUSE TRACKER PRO"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.Parent = Panel

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 7)
List.HorizontalAlignment = Enum.HorizontalAlignment.Center
List.SortOrder = Enum.SortOrder.LayoutOrder
List.Parent = Panel

Title.LayoutOrder = 0

local function CreateButton(text, order, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.88, 0, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(38, 42, 52)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 12
    button.Font = Enum.Font.GothamMedium
    button.Text = text
    button.LayoutOrder = order
    button.Parent = Panel

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = button

    button.MouseButton1Click:Connect(callback)

    return button
end

local function Refresh()
    UpdateAppearance()
end

CreateButton("Tamanho: +", 1, function()
    Config.Size = math.clamp(Config.Size + 2, 4, 60)
    Refresh()
end)

CreateButton("Tamanho: -", 2, function()
    Config.Size = math.clamp(Config.Size - 2, 4, 60)
    Refresh()
end)

CreateButton("Espessura: +", 3, function()
    Config.Thickness = math.clamp(Config.Thickness + 1, 1, 10)
    Refresh()
end)

CreateButton("Espessura: -", 4, function()
    Config.Thickness = math.clamp(Config.Thickness - 1, 1, 10)
    Refresh()
end)

CreateButton("Espaçamento: +", 5, function()
    Config.Gap = math.clamp(Config.Gap + 1, 0, 30)
    Refresh()
end)

CreateButton("Espaçamento: -", 6, function()
    Config.Gap = math.clamp(Config.Gap - 1, 0, 30)
    Refresh()
end)

local Colors = {
    Color3.fromRGB(0, 255, 120),
    Color3.fromRGB(255, 50, 50),
    Color3.fromRGB(0, 170, 255),
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(255, 220, 0),
    Color3.fromRGB(200, 0, 255),
}

local colorIndex = 1

CreateButton("Alterar cor", 7, function()
    colorIndex = colorIndex % #Colors + 1
    Config.Color = Colors[colorIndex]
    Refresh()
end)

CreateButton("Ponto central: ON/OFF", 8, function()
    Config.ShowDot = not Config.ShowDot
    Refresh()
end)

CreateButton("Círculo: ON/OFF", 9, function()
    Config.ShowCircle = not Config.ShowCircle
    Refresh()
end)

CreateButton("Contorno: ON/OFF", 10, function()
    Config.Outline = not Config.Outline
    Refresh()
end)

CreateButton("Transparência: alternar", 11, function()
    if Config.Transparency == 0 then
        Config.Transparency = 0.5
    else
        Config.Transparency = 0
    end
    Refresh()
end)

local Status = CreateButton("Tracker: ON", 12, function()
    Config.Enabled = not Config.Enabled
    Status.Text = Config.Enabled and "Tracker: ON" or "Tracker: OFF"
    Tracker.Visible = Config.Enabled
    UIS.MouseIconEnabled = not Config.Enabled
end)

-- =========================================
-- MOVIMENTAÇÃO DO PAINEL
-- =========================================

local dragging = false
local dragStart
local startPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Panel.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart

        Panel.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- =========================================
-- TECLA DE ATIVAÇÃO
-- =========================================

UIS.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Config.ToggleKey and not processed then
        Panel.Visible = not Panel.Visible
    end
end)

-- =========================================
-- LOOP DE PRECISÃO
-- =========================================

local connection

connection = RunService.RenderStepped:Connect(function()
    if not Config.Enabled then
        return
    end

    local mousePosition = UIS:GetMouseLocation()

    Tracker.Position = UDim2.fromOffset(
        mousePosition.X,
        mousePosition.Y
    )
end)

-- =========================================
-- INICIALIZAÇÃO
-- =========================================

UpdateAppearance()
Tracker.Visible = Config.Enabled
UIS.MouseIconEnabled = not Config.Enabled
