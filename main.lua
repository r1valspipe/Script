--[[
    ZeninUI — standalone Roblox GUI library (FIXED)
    Style: Zenin Internal (dark + purple, left sidebar)
    Toggle: RightShift (default)
]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LP = Players.LocalPlayer

local Theme = {
    Background    = Color3.fromRGB(15, 15, 18),
    Sidebar       = Color3.fromRGB(20, 20, 25),
    Panel         = Color3.fromRGB(25, 25, 32),
    Element       = Color3.fromRGB(30, 30, 38),
    ElementHover  = Color3.fromRGB(38, 38, 48),
    Accent        = Color3.fromRGB(139, 92, 246),
    AccentDark    = Color3.fromRGB(109, 62, 216),
    Text          = Color3.fromRGB(240, 240, 245),
    TextDim       = Color3.fromRGB(150, 150, 165),
    Border        = Color3.fromRGB(45, 45, 55),
    Success       = Color3.fromRGB(34, 197, 94),
    Danger        = Color3.fromRGB(239, 68, 68),
    Font          = Enum.Font.Gotham,
    FontBold      = Enum.Font.GothamBold,
}

local Flags = {}

local function new(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then inst[k] = v end
    end
    if parent then inst.Parent = parent end
    return inst
end

local function corner(parent, r)
    return new("UICorner", { CornerRadius = UDim.new(0, r or 6) }, parent)
end

local function stroke(parent, color, thickness, transparency)
    return new("UIStroke", {
        Color = color or Theme.Border,
        Thickness = thickness or 1,
        Transparency = transparency or 0.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function padding(parent, all)
    return new("UIPadding", {
        PaddingTop = UDim.new(0, all or 8),
        PaddingBottom = UDim.new(0, all or 8),
        PaddingLeft = UDim.new(0, all or 8),
        PaddingRight = UDim.new(0, all or 8),
    }, parent)
end

local function tween(inst, props, time)
    local t = TweenService:Create(
        inst,
        TweenInfo.new(time or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

local ZeninUI = {}

function ZeninUI:CreateWindow(opts)
    opts = opts or {}
    local self = {}

    local gui = new("ScreenGui", {
        Name = "ZeninUI",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    -- FIX 1: безопасный родитель
    local ok = pcall(function() gui.Parent = CoreGui end)
    if not ok or not gui.Parent then
        gui.Parent = LP:WaitForChild("PlayerGui")
    end

    local main = new("Frame", {
        Name = "Main",
        Size = opts.Size or UDim2.fromOffset(640, 420),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, gui)
    corner(main, 10)
    stroke(main, Theme.Border, 1, 0.3)

    local scale = new("UIScale", { Scale = 0.9 }, main)
    tween(scale, { Scale = 1 }, 0.25)

    new("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
    }, main)

    local topbar = new("Frame", {
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.new(0, 0, 0, 2),
        BackgroundColor3 = Theme.Sidebar,
        BorderSizePixel = 0,
    }, main)

    new("TextLabel", {
        Size = UDim2.new(1, -120, 1, 0),
        Position = UDim2.new(0, 16, 0, 0),
        BackgroundTransparency = 1,
        Text = opts.Title or "Zenin Internal",
        Font = Theme.FontBold,
        TextSize = 15,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, topbar)

    new("TextLabel", {
        Size = UDim2.new(0, 80, 1, 0),
        Position = UDim2.new(1, -120, 0, 0),
        BackgroundTransparency = 1,
        Text = opts.Subtitle or "v1.0",
        Font = Theme.Font,
        TextSize = 12,
        TextColor3 = Theme.TextDim,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, topbar)

    local close = new("TextButton", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, -36, 0.5, -14),
        BackgroundColor3 = Theme.Element,
        Text = "✕",
        Font = Theme.FontBold,
        TextSize = 14,
        TextColor3 = Theme.TextDim,
        AutoButtonColor = false,
    }, topbar)
    corner(close, 6)

    local sidebar = new("Frame", {
        Size = UDim2.new(0, 150, 1, -42),
        Position = UDim2.new(0, 0, 0, 42),
        BackgroundColor3 = Theme.Sidebar,
        BorderSizePixel = 0,
    }, main)

    -- FIX 3: явный CanvasSize
    local content = new("ScrollingFrame", {
        Size = UDim2.new(1, -150, 1, -42),
        Position = UDim2.new(0, 150, 0, 42),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }, main)
    padding(content, 12)
    new("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10),
    }, content)

    local tabList = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, sidebar)
    padding(tabList, 8)
    new("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
    }, tabList)

    -- drag
    local dragging, dragStart, startPos
    topbar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local d = input.Position - dragStart
            main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)

    -- toggle key
    local visible = true
    local toggleKey = opts.ToggleKey or Enum.KeyCode.RightShift
    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == toggleKey then
            visible = not visible
            main.Visible = visible
        end
    end)

    close.MouseButton1Click:Connect(function() main.Visible = false end)

    -- tabs
    local tabs, tabButtons = {}, {}
    local currentTab = nil

    local function selectTab(name)
        for n, t in pairs(tabs) do t.content.Visible = (n == name) end
        for n, b in pairs(tabButtons) do
            local active = (n == name)
            tween(b, { BackgroundColor3 = active and Theme.Element or Theme.Sidebar }, 0.15)
            b.TextColor3 = active and Theme.Text or Theme.TextDim
            local ind = b:FindFirstChild("Indicator")
            if ind then ind.Visible = active end
        end
        currentTab = name
    end

    function self:AddTab(name)
        local tabContent = new("Frame", {
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Visible = false,
        }, content)
        new("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10),
        }, tabContent)

        local btn = new("TextButton", {
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.Sidebar,
            Text = "  " .. name,
            Font = Theme.Font,
            TextSize = 13,
            TextColor3 = Theme.TextDim,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
        }, tabList)
        corner(btn, 6)
        local ind = new("Frame", {
            Name = "Indicator",
            Size = UDim2.new(0, 3, 0.6, 0),
            Position = UDim2.new(0, 0, 0.2, 0),
            BackgroundColor3 = Theme.Accent,
            BorderSizePixel = 0,
            Visible = false,
        }, btn)
        corner(ind, 2)

        btn.MouseButton1Click:Connect(function() selectTab(name) end)

        tabs[name] = { content = tabContent }
        tabButtons[name] = btn
        if not currentTab then selectTab(name) end

        local tab = {}

        function tab:AddGroupbox(title)
            local group = new("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                BackgroundColor3 = Theme.Panel,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.Y,
            }, tabContent)
            corner(group, 8)
            stroke(group, Theme.Border, 1, 0.5)

            local header = new("Frame", {
                Size = UDim2.new(1, 0, 0, 28),
                BackgroundTransparency = 1,
            }, group)
            new("TextLabel", {
                Size = UDim2.new(1, -20, 1, 0),
                Position = UDim2.new(0, 10, 0, 0),
                BackgroundTransparency = 1,
                Text = title,
                Font = Theme.FontBold,
                TextSize = 12,
                TextColor3 = Theme.Accent,
                TextXAlignment = Enum.TextXAlignment.Left,
            }, header)
            new("Frame", {
                Size = UDim2.new(1, -20, 0, 1),
                Position = UDim2.new(0, 10, 0, 28),
                BackgroundColor3 = Theme.Border,
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
            }, group)

            local body = new("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                Position = UDim2.new(0, 0, 0, 29),
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
            }, group)
            padding(body, 10)
            new("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8),
            }, body)

            local g = {}

            function g:AddToggle(id, o)
                o = o or {}
                Flags[id] = o.Default or false
                local row = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 28),
                    BackgroundTransparency = 1,
                }, body)
                new("TextLabel", {
                    Size = UDim2.new(1, -50, 1, 0),
                    BackgroundTransparency = 1,
                    Text = o.Text or id,
                    Font = Theme.Font,
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, row)

                local switch = new("Frame", {
                    Size = UDim2.fromOffset(36, 18),
                    Position = UDim2.new(1, -36, 0.5, -9),
                    BackgroundColor3 = Flags[id] and Theme.Accent or Theme.Element,
                    BorderSizePixel = 0,
                }, row)
                corner(switch, 9)

                local knob = new("Frame", {
                    Size = UDim2.fromOffset(14, 14),
                    Position = Flags[id] and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                }, switch)
                corner(knob, 7)

                local btn = new("TextButton", {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    Text = "",
                }, row)

                local function set(v)
                    Flags[id] = v
                    tween(switch, { BackgroundColor3 = v and Theme.Accent or Theme.Element }, 0.15)
                    tween(knob, { Position = v and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7) }, 0.15)
                    if o.Callback then o.Callback(v) end
                end

                btn.MouseButton1Click:Connect(function() set(not Flags[id]) end)
                return { Set = set, Get = function() return Flags[id] end }
            end

            function g:AddSlider(id, o)
                o = o or {}
                Flags[id] = o.Default or o.Min or 0
                local row = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 44),
                    BackgroundTransparency = 1,
                }, body)

                new("TextLabel", {
                    Size = UDim2.new(1, -60, 0, 16),
                    BackgroundTransparency = 1,
                    Text = o.Text or id,
                    Font = Theme.Font,
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, row)

                local valueLabel = new("TextLabel", {
                    Size = UDim2.new(0, 60, 0, 16),
                    Position = UDim2.new(1, -60, 0, 0),
                    BackgroundTransparency = 1,
                    Text = tostring(Flags[id]) .. (o.Suffix or ""),
                    Font = Theme.FontBold,
                    TextSize = 12,
                    TextColor3 = Theme.Accent,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }, row)

                local track = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 6),
                    Position = UDim2.new(0, 0, 0, 30),
                    BackgroundColor3 = Theme.Element,
                    BorderSizePixel = 0,
                }, row)
                corner(track, 3)

                local minV, maxV = o.Min or 0, o.Max or 100
                local function pct(v)
                    return math.clamp((v - minV) / (maxV - minV), 0, 1)
                end

                local fill = new("Frame", {
                    Size = UDim2.new(pct(Flags[id]), 0, 1, 0),
                    BackgroundColor3 = Theme.Accent,
                    BorderSizePixel = 0,
                }, track)
                corner(fill, 3)

                local knob = new("Frame", {
                    Size = UDim2.fromOffset(12, 12),
                    Position = UDim2.new(pct(Flags[id]), -6, 0.5, -6),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                }, track)
                corner(knob, 6)

                local draggingSlider = false
                local function updateFromX(x)
                    local rel = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
                    local raw = minV + (maxV - minV) * rel
                    local step = o.Rounding or 1
                    local v = math.floor(raw / step + 0.5) * step
                    v = math.clamp(v, minV, maxV)
                    Flags[id] = v
                    fill.Size = UDim2.new(pct(v), 0, 1, 0)
                    knob.Position = UDim2.new(pct(v), -6, 0.5, -6)
                    valueLabel.Text = tostring(v) .. (o.Suffix or "")
                    if o.Callback then o.Callback(v) end
                end

                track.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        draggingSlider = true
                        updateFromX(input.Position.X)
                    end
                end)
                UserInputService.InputChanged:Connect(function(input)
                    if draggingSlider and input.UserInputType == Enum.UserInputType.MouseMovement then
                        updateFromX(input.Position.X)
                    end
                end)
                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then draggingSlider = false end
                end)

                return {
                    Set = function(v)
                        Flags[id] = v
                        fill.Size = UDim2.new(pct(v), 0, 1, 0)
                        knob.Position = UDim2.new(pct(v), -6, 0.5, -6)
                        valueLabel.Text = tostring(v) .. (o.Suffix or "")
                        if o.Callback then o.Callback(v) end
                    end,
                    Get = function() return Flags[id] end,
                }
            end

            function g:AddDropdown(id, o)
                o = o or {}
                local multi = o.Multi or false
                if multi then
                    Flags[id] = o.Default or {}
                else
                    Flags[id] = o.Default or (o.Options and o.Options[1]) or ""
                end

                local row = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                }, body)
                new("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }, row)

                new("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Text = o.Text or id,
                    Font = Theme.Font,
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, row)

                local function displayValue()
                    if multi then
                        local t = {}
                        for k in pairs(Flags[id]) do table.insert(t, k) end
                        return #t > 0 and table.concat(t, ", ") or "None"
                    else
                        return Flags[id] ~= "" and Flags[id] or "None"
                    end
                end

                local btn = new("TextButton", {
                    Size = UDim2.new(1, 0, 0, 30),
                    BackgroundColor3 = Theme.Element,
                    Text = "",
                    AutoButtonColor = false,
                }, row)
                corner(btn, 6)
                stroke(btn, Theme.Border, 1, 0.5)

                local valueLabel = new("TextLabel", {
                    Size = UDim2.new(1, -40, 1, 0),
                    Position = UDim2.new(0, 10, 0, 0),
                    BackgroundTransparency = 1,
                    Text = displayValue(),
                    Font = Theme.Font,
                    TextSize = 12,
                    TextColor3 = Theme.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }, btn)
                valueLabel.Name = "Value"

                new("TextLabel", {
                    Size = UDim2.new(0, 20, 1, 0),
                    Position = UDim2.new(1, -25, 0, 0),
                    BackgroundTransparency = 1,
                    Text = "▾",
                    Font = Theme.FontBold,
                    TextSize = 14,
                    TextColor3 = Theme.TextDim,
                }, btn)

                local list = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    BackgroundColor3 = Theme.Panel,
                    BorderSizePixel = 0,
                    Visible = false,
                    AutomaticSize = Enum.AutomaticSize.Y,
                }, row)
                corner(list, 6)
                stroke(list, Theme.Border, 1, 0.5)
                padding(list, 6)
                new("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 3),
                }, list)

                local open = false
                btn.MouseButton1Click:Connect(function()
                    open = not open
                    list.Visible = open
                end)

                local function refresh()
                    valueLabel.Text = displayValue()
                end

                for _, opt in ipairs(o.Options or {}) do
                    local optBtn = new("TextButton", {
                        Size = UDim2.new(1, 0, 0, 26),
                        BackgroundColor3 = Theme.Element,
                        Text = "  " .. opt,
                        Font = Theme.Font,
                        TextSize = 12,
                        TextColor3 = Theme.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        AutoButtonColor = false,
                    }, list)
                    corner(optBtn, 4)

                    optBtn.MouseEnter:Connect(function()
                        tween(optBtn, { BackgroundColor3 = Theme.ElementHover }, 0.1)
                    end)
                    optBtn.MouseLeave:Connect(function()
                        tween(optBtn, { BackgroundColor3 = Theme.Element }, 0.1)
                    end)

                    optBtn.MouseButton1Click:Connect(function()
                        if multi then
                            if Flags[id][opt] then
                                Flags[id][opt] = nil
                            else
                                Flags[id][opt] = true
                            end
                            refresh()
                            if o.Callback then o.Callback(Flags[id]) end
                        else
                            Flags[id] = opt
                            refresh()
                            list.Visible = false
                            open = false
                            if o.Callback then o.Callback(opt) end
                        end
                    end)
                end

                return {
                    Set = function(v)
                        Flags[id] = v
                        refresh()
                        if o.Callback then o.Callback(v) end
                    end,
                    Get = function() return Flags[id] end,
                }
            end

            function g:AddKeybind(id, o)
                o = o or {}
                Flags[id] = o.Default or Enum.KeyCode.Unknown

                local row = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 28),
                    BackgroundTransparency = 1,
                }, body)
                new("TextLabel", {
                    Size = UDim2.new(1, -80, 1, 0),
                    BackgroundTransparency = 1,
                    Text = o.Text or id,
                    Font = Theme.Font,
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, row)

                local keyBtn = new("TextButton", {
                    Size = UDim2.fromOffset(70, 24),
                    Position = UDim2.new(1, -70, 0.5, -12),
                    BackgroundColor3 = Theme.Element,
                    Text = Flags[id].Name,
                    Font = Theme.FontBold,
                    TextSize = 12,
                    TextColor3 = Theme.Accent,
                    AutoButtonColor = false,
                }, row)
                corner(keyBtn, 6)
                stroke(keyBtn, Theme.Border, 1, 0.5)

                local listening = false
                keyBtn.MouseButton1Click:Connect(function()
                    listening = true
                    keyBtn.Text = "..."
                    keyBtn.TextColor3 = Theme.TextDim
                end)

                UserInputService.InputBegan:Connect(function(input, gp)
                    if listening and input.UserInputType == Enum.UserInputType.Keyboard then
                        Flags[id] = input.KeyCode
                        keyBtn.Text = input.KeyCode.Name
                        keyBtn.TextColor3 = Theme.Accent
                        listening = false
                        if o.Callback then o.Callback(input.KeyCode) end
                        return
                    end
                    if gp then return end
                    if input.KeyCode == Flags[id] and o.OnPress then
                        o.OnPress()
                    end
                end)

                return { Get = function() return Flags[id] end }
            end

            function g:AddButton(id, o)
                o = o or {}
                local btn = new("TextButton", {
                    Size = UDim2.new(1, 0, 0, 30),
                    BackgroundColor3 = Theme.Element,
                    Text = o.Text or id,
                    Font = Theme.FontBold,
                    TextSize = 12,
                    TextColor3 = Theme.Text,
                    AutoButtonColor = false,
                }, body)
                corner(btn, 6)
                stroke(btn, Theme.Border, 1, 0.5)

                btn.MouseEnter:Connect(function()
                    tween(btn, { BackgroundColor3 = Theme.Accent }, 0.15)
                end)
                btn.MouseLeave:Connect(function()
                    tween(btn, { BackgroundColor3 = Theme.Element }, 0.15)
                end)
                btn.MouseButton1Click:Connect(function()
                    if o.Callback then o.Callback() end
                end)
            end

            function g:AddLabel(text)
                new("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 20),
                    BackgroundTransparency = 1,
                    Text = text,
                    Font = Theme.Font,
                    TextSize = 12,
                    TextColor3 = Theme.TextDim,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, body)
            end

            return g
        end

        return tab
    end

    -- notifications
    local notifContainer = new("Frame", {
        Size = UDim2.fromOffset(280, 0),
        Position = UDim2.new(1, -300, 1, -20),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, gui)
    new("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDim.new(0, 8),
    }, notifContainer)

    local notifOrder = 0
    function self:Notify(title, text, duration)
        duration = duration or 3
        notifOrder = notifOrder + 1
        local n = new("Frame", {
            Size = UDim2.new(1, 0, 0, 60),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
            LayoutOrder = -notifOrder,
        }, notifContainer)
        corner(n, 8)
        stroke(n, Theme.Accent, 1, 0.3)

        new("Frame", {
            Size = UDim2.new(0, 3, 1, 0),
            BackgroundColor3 = Theme.Accent,
            BorderSizePixel = 0,
        }, n)

        new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 20),
            Position = UDim2.new(0, 12, 0, 8),
            BackgroundTransparency = 1,
            Text = title,
            Font = Theme.FontBold,
            TextSize = 13,
            TextColor3 = Theme.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, n)

        new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 24),
            Position = UDim2.new(0, 12, 0, 28),
            BackgroundTransparency = 1,
            Text = text,
            Font = Theme.Font,
            TextSize = 11,
            TextColor3 = Theme.TextDim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
        }, n)

        local slide = new("UIScale", { Scale = 0.8 }, n)
        tween(slide, { Scale = 1 }, 0.2)

        task.delay(duration, function()
            if n and n.Parent then
                tween(n, { BackgroundTransparency = 1 }, 0.3)
                tween(slide, { Scale = 0.8 }, 0.3)
                task.wait(0.3)
                n:Destroy()
            end
        end)
    end

    function self:GetFlags() return Flags end
    function self:Toggle() main.Visible = not main.Visible end

    return self
end

return ZeninUI
