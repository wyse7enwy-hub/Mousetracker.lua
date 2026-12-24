
-- MOUSETRACKER PRO v2.0
-- Visual reticle following the mouse pointer.
-- No camera manipulation or automatic player targeting.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
if not Player then return end

-- Cleanup previous version
local function getParent()
    if type(gethui) == "function" then
        local ok, result = pcall(gethui)
        if ok and result then return result end
    end

    return Player:WaitForChild("PlayerGui")
end

local Parent = getParent()

local old = Parent:FindFirstChild("MouseTrackerPro")
if old then old:Destroy() end

-- CONFIGURATION
local Config = {
    Enabled = true,
    Size = 18,
    Thickness = 3,
    Gap = 5,
    Transparency = 0,
    ColorIndex = 1,
    ShowDot = true,
    ShowCircle = false,
    Outline = true
}

local Colors = {
    Color3.fromRGB(0,255,145),
    Color3.fromRGB(0,205,255),
    Color3.fromRGB(183,100,255),
    Color3.fromRGB(255,75,90),
    Color3.fromRGB(255,220,75),
    Color3.fromRGB(245,248,255)
}

local Theme = {
    Background = Color3.fromRGB(13,16,23),
    Surface = Color3.fromRGB(22,27,37),
    Surface2 = Color3.fromRGB(30,37,49),
    Text = Color3.fromRGB(238,243,250),
    Muted = Color3.fromRGB(145,157,176),
    Accent = Color3.fromRGB(0,255,145),
    Stroke = Color3.fromRGB(48,59,75)
}

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "MouseTrackerPro"
Gui.IgnoreGuiInset = true
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 999999
Gui.Parent = Parent

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,radius or 8)
    c.Parent = obj
end

local function Stroke(obj,color,thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

-- RETICLE
local Reticle = Instance.new("Frame")
Reticle.Name = "Reticle"
Reticle.AnchorPoint = Vector2.new(0.5,0.5)
Reticle.Size = UDim2.fromOffset(1,1)
Reticle.BackgroundTransparency = 1
Reticle.Parent = Gui

local function Part(name)
    local p = Instance.new("Frame")
    p.Name = name
    p.BorderSizePixel = 0
    p.BackgroundColor3 = Colors[Config.ColorIndex]
    p.Parent = Reticle
    return p
end

local Parts = {
    Top = Part("Top"),
    Bottom = Part("Bottom"),
    Left = Part("Left"),
    Right = Part("Right"),
    Dot = Part("Dot")
}

local Circle = Instance.new("Frame")
Circle.Name = "Circle"
Circle.BackgroundTransparency = 1
Circle.Parent = Reticle
Corner(Circle,100)

local CircleStroke = Stroke(Circle,Colors[1],3)

local Outlines = {}
for _,part in pairs(Parts) do
    table.insert(Outlines,Stroke(part,Color3.new(0,0,0),1))
end

local function UpdateReticle()
    local s,t,g = Config.Size,Config.Thickness,Config.Gap
    local color = Colors[Config.ColorIndex]

    for _,p in pairs(Parts) do
        p.BackgroundColor3 = color
        p.BackgroundTransparency = Config.Transparency
        p.AnchorPoint = Vector2.new(0.5,0.5)
    end

    Parts.Top.Size = UDim2.fromOffset(t,s)
    Parts.Bottom.Size = UDim2.fromOffset(t,s)
    Parts.Left.Size = UDim2.fromOffset(s,t)
    Parts.Right.Size = UDim2.fromOffset(s,t)

    Parts.Top.Position = UDim2.fromOffset(0,-g-s/2)
    Parts.Bottom.Position = UDim2.fromOffset(0,g+s/2)
    Parts.Left.Position = UDim2.fromOffset(-g-s/2,0)
    Parts.Right.Position = UDim2.fromOffset(g+s/2,0)

    Parts.Dot.Size = UDim2.fromOffset(t+1,t+1)
    Parts.Dot.Position = UDim2.fromOffset(0,0)
    Parts.Dot.Visible = Config.ShowDot

    Circle.Size = UDim2.fromOffset((s+g)*2,(s+g)*2)
    Circle.Position = UDim2.fromOffset(0,0)
    Circle.Visible = Config.ShowCircle

    CircleStroke.Color = color
    CircleStroke.Thickness = t
    CircleStroke.Transparency = Config.Transparency

    for _,outline in ipairs(Outlines) do
        outline.Enabled = Config.Outline
    end
end

-- PANEL
local Panel = Instance.new("Frame")
Panel.Size = UDim2.fromOffset(330,440)
Panel.Position = UDim2.new(0,24,0.5,-220)
Panel.BackgroundColor3 = Theme.Background
Panel.BorderSizePixel = 0
Panel.Parent = Gui
Corner(Panel,14)
Stroke(Panel,Theme.Stroke)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,68)
Header.BackgroundColor3 = Theme.Surface
Header.BorderSizePixel = 0
Header.Parent = Panel
Corner(Header,14)

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(1,-60,0,25)
HeaderTitle.Position = UDim2.fromOffset(20,10)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "MOUSETRACKER PRO"
HeaderTitle.TextColor3 = Theme.Text
HeaderTitle.TextSize = 16
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1,-60,0,18)
Subtitle.Position = UDim2.fromOffset(20,35)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "VISUAL RETICLE SYSTEM"
Subtitle.TextColor3 = Theme.Accent
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.GothamMedium
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(0,78)
Content.Size = UDim2.new(1,0,1,-90)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Theme.Accent
Content.CanvasSize = UDim2.fromOffset(0,0)
Content.Parent = Panel

local Padding = Instance.new("UIPadding")
Padding.PaddingLeft = UDim.new(0,16)
Padding.PaddingRight = UDim.new(0,16)
Padding.PaddingTop = UDim.new(0,5)
Padding.Parent = Content

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,9)
Layout.Parent = Content

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.fromOffset(
        0,Layout.AbsoluteContentSize.Y+15
    )
end)

local function Section(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,0,0,20)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Theme.Accent
    l.TextSize = 11
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = Content
end

local function Button(text,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,34)
    b.BackgroundColor3 = Theme.Surface2
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Theme.Text
    b.TextSize = 12
    b.Font = Enum.Font.GothamMedium
    b.Parent = Content
    Corner(b,8)
    Stroke(b,Theme.Stroke)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function Row(label,leftText,rightText,leftCallback,rightCallback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1,0,0,55)
    frame.BackgroundTransparency = 1
    frame.Parent = Content

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1,0,0,20)
    title.BackgroundTransparency = 1
    title.Text = label
    title.TextColor3 = Theme.Text
    title.TextSize = 12
    title.Font = Enum.Font.GothamMedium
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame

    for i,data in ipairs({
        {leftText,leftCallback,0},
        {rightText,rightCallback,0.5}
    }) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0.5,-5,0,30)
        b.Position = UDim2.new(data[3],data[3] == 0 and 0 or 5,0,24)
        b.BackgroundColor3 = Theme.Surface2
        b.BorderSizePixel = 0
        b.Text = data[1]
        b.TextColor3 = Theme.Text
        b.TextSize = 11
        b.Font = Enum.Font.GothamMedium
        b.Parent = frame
        Corner(b,7)
        b.MouseButton1Click:Connect(data[2])
    end
end

local function Toggle(label,getter,setter)
    local b
    local function refresh()
        b.Text = label.."     "..(getter() and "ON" or "OFF")
        b.TextColor3 = getter() and Theme.Accent or Theme.Muted
    end

    b = Button(label,function()
        setter(not getter())
        refresh()
        UpdateReticle()
    end)
    refresh()
    return b
end

Section("RETICLE SETTINGS")

local statusButton = Toggle("Reticle enabled",
    function() return Config.Enabled end,
    function(v)
        Config.Enabled = v
        Reticle.Visible = v
    end
)

Row("Reticle size","− Smaller","+ Larger",
    function()
        Config.Size = math.clamp(Config.Size-2,4,60)
        UpdateReticle()
    end,
    function()
        Config.Size = math.clamp(Config.Size+2,4,60)
        UpdateReticle()
    end
)

Row("Thickness","− Thinner","+ Thicker",
    function()
        Config.Thickness = math.clamp(Config.Thickness-1,1,10)
        UpdateReticle()
    end,
    function()
        Config.Thickness = math.clamp(Config.Thickness+1,1,10)
        UpdateReticle()
    end
)

Row("Spacing","− Closer","+ Wider",
    function()
        Config.Gap = math.clamp(Config.Gap-1,0,30)
        UpdateReticle()
    end,
    function()
        Config.Gap = math.clamp(Config.Gap+1,0,30)
        UpdateReticle()
    end
)

Section("APPEARANCE")

local colorButton
colorButton = Button("Change color",function()
    Config.ColorIndex = Config.ColorIndex % #Colors + 1
    colorButton.Text = "Color: "..Config.ColorIndex.."/"..#Colors
    UpdateReticle()
end)

Toggle("Center dot",
    function() return Config.ShowDot end,
    function(v) Config.ShowDot = v end
)

Toggle("Outer circle",
    function() return Config.ShowCircle end,
    function(v) Config.ShowCircle = v end
)

Toggle("Black outline",
    function() return Config.Outline end,
    function(v) Config.Outline = v end
)

local transparencyButton
transparencyButton = Button("Transparency: 0%",function()
    Config.Transparency = Config.Transparency == 0 and 0.35 or 0
    transparencyButton.Text = "Transparency: "..math.floor(Config.Transparency*100).."%"
    UpdateReticle()
end)

Section("CONTROLS")

Button("Hide settings  [RightShift]",function()
    Panel.Visible = false
end)

-- DRAG PANEL
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Panel.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position-dragStart
        Panel.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset+delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- KEYBINDS
local inputConnection = UIS.InputBegan:Connect(function(input,processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        Panel.Visible = not Panel.Visible
    elseif input.KeyCode == Enum.KeyCode.RightControl then
        Config.Enabled = not Config.Enabled
        Reticle.Visible = Config.Enabled
        statusButton.Text = "Reticle enabled     "..(Config.Enabled and "ON" or "OFF")
        statusButton.TextColor3 = Config.Enabled and Theme.Accent or Theme.Muted
    end
end)

-- MOUSE FOLLOW
local renderConnection = RunService.RenderStepped:Connect(function()
    if not Config.Enabled then return end

    local position = UIS:GetMouseLocation()
    Reticle.Position = UDim2.fromOffset(position.X,position.Y)
end)

UpdateReticle()
Reticle.Visible = Config.Enabled

Gui.Destroying:Connect(function()
    renderConnection:Disconnect()
    inputConnection:Disconnect()
end)

print("[MouseTracker Pro] Loaded successfully.")
print("RightShift: Panel | RightControl: Reticle")
