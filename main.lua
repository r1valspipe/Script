--[[ ═══════════════════════════════════════════════════════════════
     Unknown Threat v23 — FINAL (Diagnostics + All Fixes)
     ESP · Aimbot · Hitbox · Prompt · SkillCheck · NoRecoil
     · SPH WeaponStats · Tracker · Radar · Crosshair · Stats · DamageLog
     Key: 123 · Panic: RightShift · Toggle UI: RightControl
     ═══════════════════════════════════════════════════════════════ ]]

getgenv().SecureMode = true

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui    = game:GetService("CoreGui")
local UIS        = game:GetService("UserInputService")
local Lighting   = game:GetService("Lighting")
local Tween      = game:GetService("TweenService")
local LP         = Players.LocalPlayer

local function getCamera()
    return workspace.CurrentCamera
end

-- [FIX 1] Надёжный поиск скрытого родителя
local function getHiddenParent()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    ok, hui = pcall(function() return protect_gui and protect_gui() end)
    if ok and hui then return hui end
    ok, hui = pcall(function() return get_hidden_gui and get_hidden_gui() end)
    if ok and hui then return hui end
    local cg = CoreGui
    ok = pcall(function() local f = Instance.new("Folder"); f.Parent = cg; f:Destroy() end)
    if ok then return cg end
    return LP:WaitForChild("PlayerGui")
end
local HIDDEN = getHiddenParent()
warn("[UT] HIDDEN =", HIDDEN)

-- ═══════════════ KEY GATE ═══════════════
local function showKeyGate()
    local keyGui = Instance.new("ScreenGui")
    keyGui.Name = "UT_KeyGate"; keyGui.ResetOnSpawn = false
    keyGui.IgnoreGuiInset = true; keyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    keyGui.DisplayOrder = 999
    keyGui.Parent = HIDDEN

    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.new(0, 0, 0)
    overlay.BackgroundTransparency = 0.5
    overlay.BorderSizePixel = 0
    overlay.Parent = keyGui

    local main = Instance.new("Frame")
    main.Size = UDim2.fromOffset(380, 240)
    main.Position = UDim2.new(0.5, -190, 0.5, -120)
    main.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    main.BorderSizePixel = 0
    main.Parent = keyGui
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = main
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(45, 45, 60); s.Thickness = 1; s.Parent = main

    local title = Instance.new("TextLabel")
    title.Text = "Unknown Threat"; title.Font = Enum.Font.GothamBold
    title.TextSize = 18; title.TextColor3 = Color3.fromRGB(240, 240, 250)
    title.BackgroundTransparency = 1; title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.fromOffset(0, 20); title.Parent = main

    local sub = Instance.new("TextLabel")
    sub.Text = "Authentication Required"; sub.Font = Enum.Font.Gotham
    sub.TextSize = 13; sub.TextColor3 = Color3.fromRGB(150, 150, 165)
    sub.BackgroundTransparency = 1; sub.Size = UDim2.new(1, 0, 0, 20)
    sub.Position = UDim2.fromOffset(0, 50); sub.Parent = main

    local box = Instance.new("TextBox")
    box.Size = UDim2.fromOffset(300, 40); box.Position = UDim2.new(0.5, -150, 0, 90)
    box.BackgroundColor3 = Color3.fromRGB(30, 30, 40); box.BorderSizePixel = 0
    box.PlaceholderText = "Enter key (123)..."
    box.PlaceholderColor3 = Color3.fromRGB(100, 100, 120)
    box.TextColor3 = Color3.fromRGB(240, 240, 250)
    box.Font = Enum.Font.Gotham; box.TextSize = 14
    box.ClearTextOnFocus = false; box.Parent = main
    local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0, 6); bc.Parent = box
    local bs = Instance.new("UIStroke"); bs.Color = Color3.fromRGB(60, 60, 80); bs.Thickness = 1; bs.Parent = box

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(300, 40); btn.Position = UDim2.new(0.5, -150, 0, 145)
    btn.BackgroundColor3 = Color3.fromRGB(138, 92, 246); btn.BorderSizePixel = 0
    btn.Text = "Authenticate"; btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold; btn.TextSize = 14; btn.Parent = main
    local btc = Instance.new("UICorner"); btc.CornerRadius = UDim.new(0, 6); btc.Parent = btn
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(150, 110, 255) end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(138, 92, 246) end)

    local status = Instance.new("TextLabel")
    status.Text = ""; status.Font = Enum.Font.Gotham; status.TextSize = 12
    status.TextColor3 = Color3.fromRGB(255, 80, 80)
    status.BackgroundTransparency = 1; status.Size = UDim2.new(1, 0, 0, 20)
    status.Position = UDim2.fromOffset(0, 195); status.Parent = main

    return keyGui, box, btn, status
end

-- ═══════════════ OBSIDIAN ═══════════════
local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local okLib, Library = pcall(function()
    return loadstring(game:HttpGet(repo .. "Library.lua"))()
end)
if not okLib or not Library then
    warn("[UT] Не удалось загрузить Obsidian Library")
    return
end
local okTM, ThemeManager = pcall(function()
    return loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
end)
local okSM, SaveManager = pcall(function()
    return loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()
end)

-- ═══════════════ MAIN ═══════════════
local function loadMain()
    local Window = Library:CreateWindow({
        Title = "Unknown Threat v23", Footer = "All-in-One",
        ToggleKeybind = Enum.KeyCode.RightControl,
        Center = true, AutoShow = true,
        Size = UDim2.fromOffset(680, 500),
    })

    -- ═══════════════ CONFIG ═══════════════
    local Config = {
        ESP = {
            Enabled = true, UseDrawing = true,
            BoxStyle = "Box",
            VisibleColor = Color3.fromRGB(0, 255, 120),
            HiddenColor = Color3.fromRGB(255, 60, 60),
            TextColor = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.GothamBold,
            TeamCheck = false, MaxDistance = 2000,
            ShowHealth = true, ShowName = true, ShowDistance = true,
            ShowSkeleton = true, ShowTracer = false, ShowHeadDot = true,
            ShowViewDir = false, ShowSpeed = false, ShowWeapon = true,
            ShowInventory = false, InventoryFilter = "", MaxInvLines = 10,
            DistanceFade = true, CornerRadius = 6,
            BoxTransparency = 1, FillTransparency = 0.6,
            TracerOrigin = "Bottom",
            RenderInterval = 0,
        },
        Aimbot = {
            Enabled = false, Silent = false,
            Smoothness = 0.15, FOV = 250,
            VisibleOnly = true, TeamCheck = true,
            TargetPart = "Head", Priority = "FOV",
            Sticky = true, UseCursor = false,
            ShowFOV = true, FOVColor = Color3.fromRGB(255, 255, 255),
            IgnoreFriends = true, FriendList = "",
            Prediction = true, BulletSpeed = 1500,
            Humanize = true, Jitter = 0.5,
            DistanceSmooth = true,
            AimKey = Enum.KeyCode.Q, AimMode = "Hold",
        },
        Hitbox = { Enabled = false, Size = 5 },
        Prompt = { Enabled = false, Duration = 0.1, RefreshRate = 1, Connection = nil, Loop = nil },
        SkillCheck = { Enabled = false, Padding = 0, ClickDelay = 0.1, PressFunction = nil },
        NoRecoil = { Enabled = false, OriginalCameraKick = nil, OriginalSetRecoil = nil },
        SPH = { Enabled = false, NoRecoil = true, NoSpread = true, InfiniteAmmo = true },
        Checkpoint = { SavedCFrame = nil },
        Visual = { Fullbright = false, Zoom = 70, ThirdPerson = false },
        Tracker = { Enabled = true },
        Radar = { Enabled = false, Size = 150, Range = 300 },
        Crosshair = { Enabled = false, Size = 10, Color = Color3.fromRGB(255, 255, 255) },
        Stats = { Enabled = true },
        DamageLog = { Enabled = true, MaxLines = 8 },
    }

    -- [FIX 2] Проверка Drawing
    local HAS_DRAWING = false
    pcall(function()
        local ok, test = pcall(function() return Drawing.new("Line") end)
        if ok and test then
            HAS_DRAWING = true
            pcall(function() test:Remove() end)
        end
    end)
    if not HAS_DRAWING then
        Config.ESP.UseDrawing = false
        warn("[UT] Drawing API недоступен — ESP в Instance-режиме")
    end

    -- ═══════════════ UTILS ═══════════════
    -- [FIX B] Устойчивый w2s
    local function w2s(pos)
        local cam = getCamera()
        if not cam then return Vector2.zero, false end
        local sp, on = cam:WorldToViewportPoint(pos)
        if sp.Z > -0.1 then
            local vp = cam.ViewportSize
            if sp.X > -vp.X and sp.X < vp.X * 2 and sp.Y > -vp.Y and sp.Y < vp.Y * 2 then
                return Vector2.new(sp.X, sp.Y), true
            end
        end
        return Vector2.zero, false
    end

    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.IgnoreWater = true

    local function isVisible(part)
        if not part or not part.Parent then return false end
        local filter = { part.Parent }
        if LP.Character then table.insert(filter, LP.Character) end
        rayParams.FilterDescendantsInstances = filter
        local cam = getCamera()
        if not cam then return false end
        return workspace:Raycast(cam.CFrame.Position, (part.Position - cam.CFrame.Position), rayParams) == nil
    end

    local function isFriend(plr)
        if not Config.Aimbot.IgnoreFriends or Config.Aimbot.FriendList == "" then return false end
        for _, name in ipairs(string.split(Config.Aimbot.FriendList, ",")) do
            local clean = string.gsub(name, "^%s*(.-)%s*$", "%1")
            if string.lower(clean) == string.lower(plr.Name) then return true end
        end
        return false
    end

    local function valid(plr)
        if plr == LP or isFriend(plr) then return false end
        local ch = plr.Character; if not ch then return false end
        local hrp = ch:FindFirstChild("HumanoidRootPart")
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 then return false end
        if Config.ESP.TeamCheck and plr.Team == LP.Team then return false end
        local cam = getCamera()
        if not cam then return false end
        local dist = (hrp.Position - cam.CFrame.Position).Magnitude
        if dist > Config.ESP.MaxDistance then return false end
        return true, hrp, hum, dist
    end

    local function getInventory(plr)
        local items = {}
        local blacklist = {}
        if Config.ESP.InventoryFilter ~= "" then
            for _, w in ipairs(string.split(Config.ESP.InventoryFilter, ",")) do
                table.insert(blacklist, string.lower(string.gsub(w, "^%s*(.-)%s*$", "%1")))
            end
        end
        local function checkAdd(name)
            local lower = string.lower(name)
            for _, b in ipairs(blacklist) do if string.find(lower, b, 1, true) then return end end
            table.insert(items, "• " .. name)
        end
        local bp = plr:FindFirstChild("Backpack")
        if bp then for _, v in ipairs(bp:GetChildren()) do if v:IsA("Tool") then checkAdd(v.Name) end end end
        if plr.Character then for _, v in ipairs(plr.Character:GetChildren()) do if v:IsA("Tool") then checkAdd(v.Name .. " [E]") end end end
        local maxLines = Config.ESP.MaxInvLines
        if #items > maxLines then
            local trimmed = {}
            for i = 1, maxLines do table.insert(trimmed, items[i]) end
            table.insert(trimmed, "• ... +" .. (#items - maxLines) .. " items")
            return table.concat(trimmed, "\n")
        end
        return #items > 0 and table.concat(items, "\n") or ""
    end

    local function getWeapon(plr)
        local ch = plr.Character
        if not ch then return nil end
        for _, c in ipairs(ch:GetChildren()) do
            if c:IsA("Tool") then return c.Name end
        end
        return nil
    end

    -- ═══════════════ ESP POOLS ═══════════════
    local dPool, iPool = {}, {}
    local iGui = nil

    local function iInit()
        if iGui then return end
        iGui = Instance.new("ScreenGui")
        iGui.Name = "."; iGui.ResetOnSpawn = false
        iGui.IgnoreGuiInset = true; iGui.DisplayOrder = 999
        iGui.Parent = HIDDEN
    end

    local function dNew()
        return {
            box = Drawing.new("Square"),
            fill = Drawing.new("Square"),
            name = Drawing.new("Text"),
            dist = Drawing.new("Text"),
            inv = Drawing.new("Text"),
            speed = Drawing.new("Text"),
            weapon = Drawing.new("Text"),
            hpBg = Drawing.new("Square"),
            hpFg = Drawing.new("Square"),
            tracer = Drawing.new("Line"),
            headDot = Drawing.new("Circle"),
            viewDir = Drawing.new("Line"),
            corners = {},
            skeleton = {},
        }
    end

    local function dSetup(d)
        d.box.Thickness = 1; d.box.Filled = false; d.box.Transparency = 1
        d.fill.Filled = true; d.fill.Transparency = 0.6
        d.name.Size = 14; d.name.Center = true; d.name.Outline = true
        d.dist.Size = 12; d.dist.Center = true; d.dist.Outline = true
        d.inv.Size = 11; d.inv.Center = true; d.inv.Outline = true
        d.speed.Size = 11; d.speed.Center = true; d.speed.Outline = true
        d.weapon.Size = 11; d.weapon.Center = true; d.weapon.Outline = true
        d.hpBg.Filled = true; d.hpBg.Color = Color3.fromRGB(40, 40, 40); d.hpBg.Transparency = 0.4
        d.hpFg.Filled = true; d.hpFg.Transparency = 1
        d.tracer.Thickness = 1; d.tracer.Transparency = 0.7
        d.headDot.Filled = true; d.headDot.Thickness = 1; d.headDot.Transparency = 1
        d.viewDir.Thickness = 1; d.viewDir.Transparency = 0.8
        for i = 1, 8 do
            local l = Drawing.new("Line")
            l.Thickness = 1; l.Transparency = 1
            d.corners[i] = l
        end
    end

    local function iAdd(plr)
        if plr == LP or iPool[plr] then return end
        iInit()
        if not iGui then return end
        local holder = Instance.new("Frame")
        holder.BackgroundTransparency = 1; holder.BorderSizePixel = 0
        holder.Visible = false; holder.Parent = iGui

        local box = Instance.new("Frame")
        box.BackgroundTransparency = 1; box.BorderSizePixel = 0
        box.Size = UDim2.fromScale(1, 1); box.Parent = holder
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, Config.ESP.CornerRadius); c.Parent = box
        local st = Instance.new("UIStroke"); st.Thickness = 1; st.Parent = box

        local fill = Instance.new("Frame")
        fill.BackgroundTransparency = Config.ESP.FillTransparency
        fill.BorderSizePixel = 0; fill.Size = UDim2.fromScale(1, 1); fill.Parent = holder
        local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, Config.ESP.CornerRadius); fc.Parent = fill
        local fg = Instance.new("UIGradient"); fg.Rotation = 90; fg.Parent = fill

        local nm = Instance.new("TextLabel")
        nm.BackgroundTransparency = 1; nm.TextStrokeTransparency = 0
        nm.Font = Config.ESP.Font; nm.TextSize = 13
        nm.Size = UDim2.new(1, 0, 0, 14); nm.Position = UDim2.new(0, 0, 0, -16); nm.Parent = holder

        local ds = Instance.new("TextLabel")
        ds.BackgroundTransparency = 1; ds.TextStrokeTransparency = 0
        ds.Font = Config.ESP.Font; ds.TextSize = 12
        ds.Size = UDim2.new(1, 0, 0, 12); ds.Position = UDim2.new(0, 0, 1, 2); ds.Parent = holder

        local inv = Instance.new("TextLabel")
        inv.BackgroundTransparency = 1; inv.TextStrokeTransparency = 0
        inv.Font = Config.ESP.Font; inv.TextSize = 11
        inv.Size = UDim2.new(1, 0, 0, 12); inv.Position = UDim2.new(0, 0, 1, 16)
        inv.Visible = false; inv.Parent = holder

        local hpBg = Instance.new("Frame")
        hpBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40); hpBg.BackgroundTransparency = 0.4
        hpBg.BorderSizePixel = 0; hpBg.Size = UDim2.new(0, 4, 1, 0)
        hpBg.Position = UDim2.new(0, -8, 0, 0); hpBg.Parent = holder
        local hc = Instance.new("UICorner"); hc.CornerRadius = UDim.new(0, 2); hc.Parent = hpBg
        local hpFg = Instance.new("Frame")
        hpFg.BackgroundColor3 = Color3.fromRGB(0, 255, 80); hpFg.BorderSizePixel = 0
        hpFg.Size = UDim2.new(1, 0, 1, 0); hpFg.Parent = hpBg
        local hfc = Instance.new("UICorner"); hfc.CornerRadius = UDim.new(0, 2); hfc.Parent = hpFg

        iPool[plr] = {
            holder = holder, box = box, st = st, fill = fill, fg = fg,
            nm = nm, ds = ds, inv = inv, hpBg = hpBg, hpFg = hpFg,
        }
    end

    local function sync(plr)
        if plr == LP then return end
        if Config.ESP.UseDrawing then
            if not dPool[plr] then local d = dNew(); dSetup(d); dPool[plr] = d end
        else
            iAdd(plr)
        end
    end

    local function unsync(plr)
        local d = dPool[plr]
        if d then
            for k, o in pairs(d) do
                if k == "skeleton" or k == "corners" then
                    for _, l in pairs(o) do pcall(function() l:Remove() end) end
                else
                    pcall(function() o:Remove() end)
                end
            end
            dPool[plr] = nil
        end
        local i = iPool[plr]
        if i then i.holder:Destroy(); iPool[plr] = nil end
    end

    for _, p in ipairs(Players:GetPlayers()) do sync(p) end
    Players.PlayerAdded:Connect(sync)
    Players.PlayerRemoving:Connect(unsync)

    -- ═══════════════ [DEBUG] ДИАГНОСТИКА ═══════════════
    -- УДАЛИ ЭТОТ БЛОК ПОСЛЕ ОТЛАДКИ
    task.spawn(function()
        task.wait(3)
        warn("=== UT DIAGNOSTIC ===")
        warn("HIDDEN:", HIDDEN)
        warn("Drawing:", typeof(Drawing), HAS_DRAWING and "OK" or "MISSING")
        local cam = workspace.CurrentCamera
        warn("Camera:", tostring(cam))
        if cam then
            warn("Camera Type:", cam.CameraType.Name)
            warn("ViewportSize:", tostring(cam.ViewportSize))
        end
        warn("Players:", #Players:GetPlayers())
        for _, p in ipairs(Players:GetPlayers()) do
            local ch = p.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            warn(string.format("  %s | char=%s hrp=%s hum=%s hp=%s",
                p.Name, tostring(ch ~= nil), tostring(hrp ~= nil),
                tostring(hum ~= nil), hum and tostring(hum.Health) or "?"))
            if hrp and cam then
                local sp = cam:WorldToViewportPoint(hrp.Position)
                warn(string.format("    w2s: Z=%.2f sp=(%.1f, %.1f)", sp.Z, sp.X, sp.Y))
            end
        end
        warn("Config.ESP.Enabled:", Config.ESP.Enabled)
        warn("Config.ESP.UseDrawing:", Config.ESP.UseDrawing)
        local dn = 0; for _ in pairs(dPool) do dn = dn + 1 end
        local inr = 0; for _ in pairs(iPool) do inr = inr + 1 end
        warn("dPool size:", dn, "iPool size:", inr)
        warn("=== END DIAGNOSTIC ===")
    end)
    -- ═══════════════ [/DEBUG] ═══════════════

    -- ═══════════════ CORNERS / SKELETON ═══════════════
    local function updateCorners(d, x, y, w, h, color, visible)
        local len = math.min(w, h) * 0.25
        local pts = {
            {x, y, x + len, y}, {x, y, x, y + len},
            {x + w, y, x + w - len, y}, {x + w, y, x + w, y + len},
            {x, y + h, x + len, y + h}, {x, y + h, x, y + h - len},
            {x + w, y + h, x + w - len, y + h}, {x + w, y + h, x + w, y + h - len},
        }
        for i = 1, 8 do
            local l = d.corners[i]
            l.Visible = visible
            if visible then
                l.From = Vector2.new(pts[i][1], pts[i][2])
                l.To = Vector2.new(pts[i][3], pts[i][4])
                l.Color = color
            end
        end
    end

    local function updateSkeleton(plr, d, color)
        local char = plr.Character
        if not char then
            for _, l in pairs(d.skeleton) do l.Visible = false end
            return
        end
        local used = {}
        for _, m in ipairs(char:GetDescendants()) do
            if m:IsA("Motor6D") and m.Part0 and m.Part1 then
                local p0, on0 = w2s(m.Part0.Position)
                local p1, on1 = w2s(m.Part1.Position)
                used[m.Name] = true
                local line = d.skeleton[m.Name]
                if not line then
                    line = Drawing.new("Line")
                    line.Thickness = 1
                    d.skeleton[m.Name] = line
                end
                if on0 and on1 then
                    line.Visible = true
                    line.From = p0; line.To = p1; line.Color = color
                else
                    line.Visible = false
                end
            end
        end
        for k, l in pairs(d.skeleton) do
            if not used[k] then l.Visible = false end
        end
    end

    -- ═══════════════ ESP RENDER ═══════════════
    local function hideAll(d)
        for k, o in pairs(d) do
            if k == "skeleton" or k == "corners" then
                for _, l in pairs(o) do pcall(function() l.Visible = false end) end
            elseif typeof(o) == "userdata" then
                pcall(function() o.Visible = false end)
            end
        end
    end

    local function renderDrawing()
        local cam = getCamera()
        if not cam then return end
        for plr, d in pairs(dPool) do
            local ok, hrp, hum, dist = valid(plr)
            if not ok then
                -- [DEBUG] лог причин отсева
                if plr ~= LP then
                    local ch = plr.Character
                    local h2 = ch and ch:FindFirstChildOfClass("Humanoid")
                    local r2 = ch and ch:FindFirstChild("HumanoidRootPart")
                    warn("[UT] invalid:", plr.Name, "char=", tostring(ch~=nil),
                        "hrp=", tostring(r2~=nil), "hum=", tostring(h2~=nil),
                        "hp=", h2 and tostring(h2.Health) or "?")
                end
                hideAll(d)
            else
                local top, tOn = w2s(hrp.Position + Vector3.new(0, 1.5, 0))
                local bot, bOn = w2s(hrp.Position - Vector3.new(0, 3, 0))
                if tOn and bOn then
                    local h = math.abs(bot.Y - top.Y)
                    local w = h * 0.55
                    local x, y = top.X - w / 2, top.Y
                    local head = plr.Character and plr.Character:FindFirstChild("Head")
                    local visible = head and isVisible(head) or false
                    local color = visible and Config.ESP.VisibleColor or Config.ESP.HiddenColor
                    local alpha = 1
                    if Config.ESP.DistanceFade then
                        alpha = math.clamp(1 - (dist / Config.ESP.MaxDistance), 0.3, 1)
                    end

                    d.box.Visible = false; d.fill.Visible = false
                    updateCorners(d, x, y, w, h, color, false)

                    if Config.ESP.BoxStyle == "Box" then
                        d.box.Visible = true
                        d.box.Size = Vector2.new(w, h)
                        d.box.Position = Vector2.new(x, y)
                        d.box.Color = color
                        d.box.Transparency = Config.ESP.BoxTransparency * alpha
                    elseif Config.ESP.BoxStyle == "Corner" or Config.ESP.BoxStyle == "Brackets" then
                        updateCorners(d, x, y, w, h, color, true)
                    elseif Config.ESP.BoxStyle == "Filled" then
                        d.fill.Visible = true
                        d.fill.Size = Vector2.new(w, h)
                        d.fill.Position = Vector2.new(x, y)
                        d.fill.Color = color
                        d.fill.Transparency = Config.ESP.FillTransparency * alpha
                    elseif Config.ESP.BoxStyle == "Circle" then
                        d.headDot.Visible = true
                        d.headDot.Radius = math.max(w, h) / 2
                        d.headDot.Position = Vector2.new(top.X, y + h / 2)
                        d.headDot.Color = color
                        d.headDot.Thickness = 1
                        d.headDot.Filled = false
                        d.headDot.Transparency = alpha
                    end

                    if Config.ESP.ShowHeadDot and head and Config.ESP.BoxStyle ~= "Circle" then
                        local hp, hpOn = w2s(head.Position)
                        if hpOn then
                            d.headDot.Visible = true
                            d.headDot.Radius = 3
                            d.headDot.Position = hp
                            d.headDot.Color = color
                            d.headDot.Filled = true
                            d.headDot.Thickness = 1
                            d.headDot.Transparency = alpha
                        else
                            d.headDot.Visible = false
                        end
                    elseif Config.ESP.BoxStyle ~= "Circle" then
                        d.headDot.Visible = false
                    end

                    if Config.ESP.ShowTracer then
                        local origin
                        if Config.ESP.TracerOrigin == "Bottom" then
                            origin = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
                        else
                            origin = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
                        end
                        d.tracer.Visible = true
                        d.tracer.From = origin
                        d.tracer.To = Vector2.new(top.X, y + h / 2)
                        d.tracer.Color = color
                    else
                        d.tracer.Visible = false
                    end

                    if Config.ESP.ShowViewDir and head then
                        local hp, hpOn = w2s(head.Position)
                        local ep, epOn = w2s(head.Position + head.CFrame.LookVector * 5)
                        if hpOn and epOn then
                            d.viewDir.Visible = true
                            d.viewDir.From = hp; d.viewDir.To = ep
                            d.viewDir.Color = color
                        else
                            d.viewDir.Visible = false
                        end
                    else
                        d.viewDir.Visible = false
                    end

                    d.name.Visible = Config.ESP.ShowName
                    d.name.Text = plr.Name
                    d.name.Position = Vector2.new(top.X, y - 16)
                    d.name.Color = Config.ESP.TextColor

                    d.dist.Visible = Config.ESP.ShowDistance
                    d.dist.Text = string.format("[%d]", math.floor(dist))
                    d.dist.Position = Vector2.new(top.X, y + h + 2)
                    d.dist.Color = Config.ESP.TextColor

                    if Config.ESP.ShowSpeed then
                        d.speed.Visible = true
                        d.speed.Text = string.format("%d spd", math.floor(hrp.AssemblyLinearVelocity.Magnitude))
                        d.speed.Position = Vector2.new(top.X, y - 30)
                        d.speed.Color = Color3.fromRGB(200, 200, 255)
                    else d.speed.Visible = false end

                    if Config.ESP.ShowWeapon then
                        local wp = getWeapon(plr)
                        if wp then
                            d.weapon.Visible = true
                            d.weapon.Text = wp
                            d.weapon.Position = Vector2.new(top.X, y + h + 14)
                            d.weapon.Color = Color3.fromRGB(255, 200, 100)
                        else d.weapon.Visible = false end
                    else d.weapon.Visible = false end

                    if Config.ESP.ShowInventory then
                        local invText = getInventory(plr)
                        d.inv.Visible = #invText > 0
                        d.inv.Text = invText
                        d.inv.Position = Vector2.new(top.X, y + h + 28)
                        d.inv.Color = Color3.fromRGB(200, 200, 255)
                    else d.inv.Visible = false end

                    if Config.ESP.ShowHealth then
                        local hpPct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                        d.hpBg.Visible = true
                        d.hpBg.Size = Vector2.new(3, h)
                        d.hpBg.Position = Vector2.new(x - 8, y)
                        d.hpFg.Visible = true
                        d.hpFg.Size = Vector2.new(3, h * hpPct)
                        d.hpFg.Position = Vector2.new(x - 8, y + h * (1 - hpPct))
                        d.hpFg.Color = Color3.fromRGB(255 * (1 - hpPct), 255 * hpPct, 0)
                    else
                        d.hpBg.Visible = false; d.hpFg.Visible = false
                    end

                    if Config.ESP.ShowSkeleton then
                        updateSkeleton(plr, d, color)
                    else
                        for _, l in pairs(d.skeleton) do l.Visible = false end
                    end
                else
                    hideAll(d)
                end
            end
        end
    end

    local function renderInstance()
        for plr, d in pairs(iPool) do
            local ok, hrp, hum, dist = valid(plr)
            if not ok then d.holder.Visible = false
            else
                local top, tOn = w2s(hrp.Position + Vector3.new(0, 1.5, 0))
                local bot, bOn = w2s(hrp.Position - Vector3.new(0, 3, 0))
                if tOn and bOn then
                    local h = math.abs(bot.Y - top.Y)
                    local w = h * 0.55
                    local head = plr.Character and plr.Character:FindFirstChild("Head")
                    local visible = head and isVisible(head) or false
                    local color = visible and Config.ESP.VisibleColor or Config.ESP.HiddenColor
                    local alpha = 1
                    if Config.ESP.DistanceFade then
                        alpha = math.clamp(1 - (dist / Config.ESP.MaxDistance), 0.3, 1)
                    end

                    d.holder.Visible = true
                    d.holder.Position = UDim2.fromOffset(top.X - w / 2, top.Y)
                    d.holder.Size = UDim2.fromOffset(w, h)

                    local style = Config.ESP.BoxStyle
                    if style == "Box" or style == "Corner" or style == "Brackets" then
                        d.box.Visible = true
                        d.box.BackgroundTransparency = 1
                        d.st.Thickness = 1
                        d.st.Color = color
                        d.st.Transparency = 1 - alpha
                    elseif style == "Filled" then
                        d.box.Visible = true
                        d.box.BackgroundTransparency = Config.ESP.FillTransparency * alpha
                        d.box.BackgroundColor3 = color
                        d.st.Thickness = 1
                        d.st.Color = color
                        d.st.Transparency = 1 - alpha
                    elseif style == "Circle" then
                        d.box.Visible = false
                    end

                    local c = d.box:FindFirstChildOfClass("UICorner")
                    if c then c.CornerRadius = UDim.new(0, Config.ESP.CornerRadius) end

                    d.nm.Visible = Config.ESP.ShowName
                    d.nm.Text = plr.Name
                    d.nm.TextColor3 = Config.ESP.TextColor
                    d.nm.Font = Config.ESP.Font

                    d.ds.Visible = Config.ESP.ShowDistance
                    d.ds.Text = string.format("[%d]", math.floor(dist))
                    d.ds.TextColor3 = Config.ESP.TextColor
                    d.ds.Font = Config.ESP.Font

                    if Config.ESP.ShowInventory then
                        local invText = getInventory(plr)
                        d.inv.Visible = #invText > 0
                        d.inv.Text = invText
                        d.inv.TextColor3 = Color3.fromRGB(200, 200, 255)
                        d.inv.Font = Config.ESP.Font
                    else d.inv.Visible = false end

                    if Config.ESP.ShowHealth then
                        local hpPct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                        d.hpBg.Visible = true; d.hpFg.Visible = true
                        d.hpFg.Size = UDim2.new(1, 0, hpPct, 0)
                        d.hpFg.Position = UDim2.new(0, 0, 1 - hpPct, 0)
                        d.hpFg.BackgroundColor3 = Color3.fromRGB(255 * (1 - hpPct), 255 * hpPct, 0)
                    else
                        d.hpBg.Visible = false; d.hpFg.Visible = false
                    end
                else
                    d.holder.Visible = false
                end
            end
        end
    end

    -- ═══════════════ AIMBOT ═══════════════
    local Aimbot = { holding = false, silentTarget = nil, stickyTarget = nil }
    local aimRayParams = RaycastParams.new()
    aimRayParams.FilterType = Enum.RaycastFilterType.Exclude
    aimRayParams.IgnoreWater = true

    local function getTargetPart(plr)
        local ch = plr.Character
        if not ch then return nil end
        return ch:FindFirstChild(Config.Aimbot.TargetPart) or ch:FindFirstChild("HumanoidRootPart")
    end

    local function canSee(part, ignoreChar)
        if not part or not part.Parent then return false end
        local filter = { part.Parent }
        if ignoreChar then table.insert(filter, ignoreChar) end
        if LP.Character then table.insert(filter, LP.Character) end
        aimRayParams.FilterDescendantsInstances = filter
        local cam = getCamera()
        if not cam then return false end
        return workspace:Raycast(cam.CFrame.Position, (part.Position - cam.CFrame.Position), aimRayParams) == nil
    end

    local function getAimTarget()
        local cam = getCamera()
        if not cam then return nil end
        local center = Config.Aimbot.UseCursor and UIS:GetMouseLocation()
            or Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)

        if Config.Aimbot.Sticky and Aimbot.stickyTarget then
            local st = Aimbot.stickyTarget
            local ok = pcall(function()
                local ch = st.Character
                if not ch then error("no char") end
                local hum = ch:FindFirstChildOfClass("Humanoid")
                local part = getTargetPart(st)
                if not (hum and hum.Health > 0 and part and part.Parent) then error("dead") end
                local sp, on = w2s(part.Position)
                if not on then error("offscreen") end
                if (sp - center).Magnitude > Config.Aimbot.FOV then error("outfov") end
            end)
            if ok then return Aimbot.stickyTarget end
            Aimbot.stickyTarget = nil
        end

        local best, bestScore = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and not isFriend(plr) then
                local ch = plr.Character
                if ch then
                    local hum = ch:FindFirstChildOfClass("Humanoid")
                    local part = getTargetPart(plr)
                    if hum and hum.Health > 0 and part and part.Parent then
                        if not (Config.Aimbot.TeamCheck and plr.Team == LP.Team) then
                            local sp, on = w2s(part.Position)
                            if on then
                                local d = (sp - center).Magnitude
                                if d <= Config.Aimbot.FOV then
                                    local ok = true
                                    if Config.Aimbot.VisibleOnly and not canSee(part, ch) then ok = false end
                                    if ok then
                                        local score
                                        if Config.Aimbot.Priority == "Distance" then
                                            score = (part.Position - cam.CFrame.Position).Magnitude
                                        elseif Config.Aimbot.Priority == "HP" then
                                            score = hum.Health
                                        else
                                            score = d
                                        end
                                        if score < bestScore then
                                            bestScore = score; best = plr
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        if best and Config.Aimbot.Sticky then Aimbot.stickyTarget = best end
        return best
    end

    local function getAimPosition(target)
        if not target or not target.Parent then return nil end
        local ch = target.Character
        if not ch then return nil end
        local part = getTargetPart(target)
        if not part or not part.Parent then return nil end
        local cam = getCamera()
        if not cam then return nil end
        local pos = part.Position
        if Config.Aimbot.Prediction then
            local hrp = ch:FindFirstChild("HumanoidRootPart")
            if hrp then
                local vel = hrp.AssemblyLinearVelocity
                local dist = (pos - cam.CFrame.Position).Magnitude
                if Config.Aimbot.BulletSpeed > 0 then
                    pos = pos + vel * (dist / Config.Aimbot.BulletSpeed)
                end
            end
        end
        if Config.Aimbot.Humanize then
            local j = Config.Aimbot.Jitter or 0
            pos = pos + Vector3.new((math.random()-0.5)*j, (math.random()-0.5)*j, (math.random()-0.5)*j)
        end
        return pos
    end

    local silentHooked = false
    local function installSilentHooks()
        if silentHooked then return end
        silentHooked = true
        pcall(function()
            local oldNamecall
            oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                local method = getnamecallmethod()
                if not checkcaller() and Config.Aimbot.Silent and Config.Aimbot.Enabled and Aimbot.holding and Aimbot.silentTarget then
                    local targetPos = getAimPosition(Aimbot.silentTarget)
                    if targetPos then
                        if method == "Raycast" and self == workspace then
                            local origin, direction, params = ...
                            return oldNamecall(self, origin, (targetPos - origin), params)
                        elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" then
                            local ray = ...
                            if typeof(ray) == "Ray" then
                                local args = table.pack(...)
                                args[1] = Ray.new(ray.Origin, (targetPos - ray.Origin))
                                return oldNamecall(self, table.unpack(args, 1, args.n))
                            end
                        end
                    end
                end
                return oldNamecall(self, ...)
            end)

            local oldIndex
            oldIndex = hookmetamethod(game, "__index", function(self, key)
                if not checkcaller() and Config.Aimbot.Silent and Config.Aimbot.Enabled and Aimbot.holding and Aimbot.silentTarget then
                    local targetPos = getAimPosition(Aimbot.silentTarget)
                    if targetPos then
                        if self == getCamera() and key == "CFrame" then
                            return CFrame.new(getCamera().CFrame.Position, targetPos)
                        end
                        local mouse = LP:GetMouse()
                        if self == mouse and key == "Hit" then
                            return CFrame.new(targetPos)
                        elseif self == mouse and key == "UnitRay" then
                            local origin = getCamera().CFrame.Position
                            return Ray.new(origin, (targetPos - origin).Unit * 1000)
                        end
                    end
                end
                return oldIndex(self, key)
            end)
        end)
    end

    local fovCircle = nil
    if HAS_DRAWING then
        fovCircle = Drawing.new("Circle")
        fovCircle.Thickness = 1
        fovCircle.Filled = false
        fovCircle.Transparency = 0.8
        fovCircle.Visible = false
    end

    -- [FIX C] BindToRenderStep с приоритетом ПОСЛЕ камеры
    local AIM_STEP_NAME = "UT_Aimbot_Step"
    pcall(function() RunService:UnbindFromRenderStep(AIM_STEP_NAME) end)
    RunService:BindToRenderStep(AIM_STEP_NAME, Enum.RenderPriority.Camera.Value + 1, function(dt)
        if fovCircle then
            local cam = getCamera()
            if cam then
                local center = Config.Aimbot.UseCursor and UIS:GetMouseLocation()
                    or Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
                fovCircle.Visible = Config.Aimbot.ShowFOV and Config.Aimbot.Enabled
                fovCircle.Position = center
                fovCircle.Radius = Config.Aimbot.FOV
                fovCircle.Color = Config.Aimbot.FOVColor
            end
        end

        if not Config.Aimbot.Enabled or not Aimbot.holding then
            Aimbot.silentTarget = nil
            return
        end

        local target = getAimTarget()
        Aimbot.silentTarget = target
        if not target then return end

        if not Config.Aimbot.Silent then
            local targetPos = getAimPosition(target)
            local cam = getCamera()
            if targetPos and cam then
                local smooth = Config.Aimbot.Smoothness
                if Config.Aimbot.DistanceSmooth then
                    smooth = smooth * math.clamp((targetPos - cam.CFrame.Position).Magnitude / 100, 0.5, 2)
                end
                local newCF = CFrame.new(cam.CFrame.Position, targetPos)
                cam.CFrame = cam.CFrame:Lerp(newCF, math.clamp(smooth, 0.01, 1))
            end
        end
    end)

    local aimToggle = false
    UIS.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == Config.Aimbot.AimKey then
            if Config.Aimbot.AimMode == "Hold" then
                Aimbot.holding = true
            else
                aimToggle = not aimToggle
                Aimbot.holding = aimToggle
            end
        end
    end)
    UIS.InputEnded:Connect(function(input, gp)
        if input.KeyCode == Config.Aimbot.AimKey and Config.Aimbot.AimMode == "Hold" then
            Aimbot.holding = false
        end
    end)

    installSilentHooks()

    -- ═══════════════ HITBOX ═══════════════
    local hitboxConn
    local hitboxOriginals = {}

    local function StartHitbox()
        if hitboxConn then return end
        hitboxConn = RunService.Heartbeat:Connect(function()
            if not Config.Hitbox.Enabled then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and hrp:IsA("BasePart") then
                        if not hitboxOriginals[hrp] then
                            hitboxOriginals[hrp] = { Size = hrp.Size, Transparency = hrp.Transparency, CanCollide = hrp.CanCollide }
                        end
                        hrp.Size = Vector3.new(Config.Hitbox.Size, Config.Hitbox.Size, Config.Hitbox.Size)
                        hrp.Transparency = 0.7
                        hrp.CanCollide = false
                    end
                end
            end
        end)
    end

    local function StopHitbox()
        if hitboxConn then hitboxConn:Disconnect(); hitboxConn = nil end
        for hrp, orig in pairs(hitboxOriginals) do
            pcall(function()
                hrp.Size = orig.Size
                hrp.Transparency = orig.Transparency
                hrp.CanCollide = orig.CanCollide
            end)
        end
        hitboxOriginals = {}
    end

    -- ═══════════════ PROMPT ═══════════════
    local function applyPrompt(p)
        if p and p:IsA("ProximityPrompt") then
            pcall(function() p.HoldDuration = Config.Prompt.Duration end)
        end
    end
    local function scanPrompts()
        for _, o in ipairs(workspace:GetDescendants()) do applyPrompt(o) end
    end
    local function StartPrompt()
        if Config.Prompt.Connection then return end
        scanPrompts()
        Config.Prompt.Connection = workspace.DescendantAdded:Connect(function(o)
            task.wait(0.05)
            if Config.Prompt.Enabled then applyPrompt(o) end
        end)
        Config.Prompt.Loop = task.spawn(function()
            while Config.Prompt.Enabled do
                task.wait(Config.Prompt.RefreshRate)
                if not Config.Prompt.Enabled then break end
                for _, o in ipairs(workspace:GetDescendants()) do
                    if o:IsA("ProximityPrompt") and o.HoldDuration ~= Config.Prompt.Duration then applyPrompt(o) end
                end
            end
        end)
    end
    local function StopPrompt()
        Config.Prompt.Enabled = false
        if Config.Prompt.Connection then Config.Prompt.Connection:Disconnect(); Config.Prompt.Connection = nil end
        Config.Prompt.Loop = nil
    end

    -- ═══════════════ SKILLCHECK ═══════════════
    local lastClick, skillConn = 0, nil
    local function getPress()
        local pg = LP:FindFirstChild("PlayerGui")
        if not pg then return nil end
        local sg = pg:FindFirstChild("SkillCheckGui")
        if not sg then return nil end
        local ls = sg:FindFirstChild("LocalScript")
        if not ls or not getsenv then return nil end
        local s, e = pcall(getsenv, ls)
        if s and e and e.press then return e.press end
        return nil
    end
    local function startSkill()
        if skillConn then return end
        skillConn = RunService.RenderStepped:Connect(function()
            if not Config.SkillCheck.Enabled or tick() - lastClick < Config.SkillCheck.ClickDelay then return end
            local pg = LP:FindFirstChild("PlayerGui")
            if not pg then return end
            local sg = pg:FindFirstChild("SkillCheckGui")
            if not sg or not sg.Enabled then return end
            local root = sg:FindFirstChild("Root")
            if not root then return end
            local bar = root:FindFirstChild("Bar")
            local btn = root:FindFirstChild("TapButton") or root:FindFirstChild("TapArea")
            if not bar or not btn then return end
            local cur = bar:FindFirstChild("Cursor")
            local zone = bar:FindFirstChild("Zone")
            if not cur or not zone then return end
            local cp, cs = cur.AbsolutePosition, cur.AbsoluteSize
            local zp, zs = zone.AbsolutePosition, zone.AbsoluteSize
            local inX = (cp.X + cs.X - Config.SkillCheck.Padding) >= zp.X and (cp.X + Config.SkillCheck.Padding) <= (zp.X + zs.X)
            local inY = (cp.Y + cs.Y > zp.Y) and (cp.Y < zp.Y + zs.Y)
            if inX and inY then
                if not Config.SkillCheck.PressFunction then Config.SkillCheck.PressFunction = getPress() end
                if Config.SkillCheck.PressFunction then
                    pcall(Config.SkillCheck.PressFunction)
                else
                    pcall(function() firesignal(btn.Activated) end)
                end
                lastClick = tick()
            end
        end)
    end
    local function stopSkill()
        if skillConn then skillConn:Disconnect(); skillConn = nil end
    end

    -- ═══════════════ NO RECOIL ═══════════════
    local function applyNoRecoil()
        local rs = game:GetService("ReplicatedStorage")
        local cc = rs:FindFirstChild("Controllers") and rs.Controllers:FindFirstChild("CameraController")
        if cc then
            pcall(function()
                local m = require(cc)
                if not Config.NoRecoil.OriginalCameraKick then
                    Config.NoRecoil.OriginalCameraKick = m.weaponKick
                    Config.NoRecoil.OriginalSetRecoil = m.setWeaponRecoil
                end
                m.weaponKick = function() end
                m.setWeaponRecoil = function() end
            end)
        end
    end
    local function removeNoRecoil()
        local rs = game:GetService("ReplicatedStorage")
        local cc = rs:FindFirstChild("Controllers") and rs.Controllers:FindFirstChild("CameraController")
        if cc and Config.NoRecoil.OriginalCameraKick then
            pcall(function()
                local m = require(cc)
                m.weaponKick = Config.NoRecoil.OriginalCameraKick
                m.setWeaponRecoil = Config.NoRecoil.OriginalSetRecoil
            end)
        end
        Config.NoRecoil.Enabled = false
    end

    -- ═══════════════ SPH WEAPONSTATS ═══════════════
    local SPH = { originals = {}, conns = {}, patchedTools = {} }

    local function findWeaponStats(tool)
        if not tool then return nil end
        for _, d in ipairs(tool:GetDescendants()) do
            if d.Name == "WeaponStats" then return d end
        end
        return nil
    end

    local function isRecoilKey(k)
        k = tostring(k):lower()
        return k:find("recoil") or k:find("kick") or k:find("spread") or k:find("sway") or k:find("shake")
    end
    local function isAmmoKey(k)
        k = tostring(k):lower()
        return k:find("ammo") or k:find("magazine") or k:find("clip") or k:find("reserve") or k:find("bullet")
    end

    local function patchModule(module)
        local ok, data = pcall(require, module)
        if not ok or type(data) ~= "table" then return end
        local function walk(tbl, path)
            for k, v in pairs(tbl) do
                if type(v) == "number" then
                    if isRecoilKey(k) and (Config.SPH.NoRecoil or Config.SPH.NoSpread) then
                        local key = path .. "." .. tostring(k)
                        if not SPH.originals[key] then SPH.originals[key] = v end
                        tbl[k] = 0
                    end
                elseif type(v) == "table" then
                    walk(v, path .. "." .. tostring(k))
                end
            end
        end
        walk(data, module.Name)
    end

    local function patchValueObject(v)
        if not v then return end
        if v:IsA("NumberValue") or v:IsA("IntValue") then
            if isRecoilKey(v.Name) and (Config.SPH.NoRecoil or Config.SPH.NoSpread) then
                if not SPH.originals[v] then SPH.originals[v] = v.Value end
                v.Value = 0
            end
        end
    end

    local function patchAttributes(inst)
        for attr, val in pairs(inst:GetAttributes()) do
            if type(val) == "number" and isRecoilKey(attr) and (Config.SPH.NoRecoil or Config.SPH.NoSpread) then
                local key = tostring(inst) .. "." .. attr
                if not SPH.originals[key] then SPH.originals[key] = val end
                pcall(function() inst:SetAttribute(attr, 0) end)
            end
        end
    end

    local function patchTool(tool)
        if not tool or SPH.patchedTools[tool] then return end
        SPH.patchedTools[tool] = true
        local stats = findWeaponStats(tool)
        if stats then
            if stats:IsA("ModuleScript") then
                patchModule(stats)
            else
                for _, d in ipairs(stats:GetDescendants()) do patchValueObject(d) end
                patchAttributes(stats)
            end
        end

        if Config.SPH.InfiniteAmmo then
            local conn = RunService.Heartbeat:Connect(function()
                if not Config.SPH.Enabled then return end
                if not tool.Parent then conn:Disconnect(); return end
                local s2 = findWeaponStats(tool)
                if not s2 then return end
                for _, d in ipairs(s2:GetDescendants()) do
                    if (d:IsA("NumberValue") or d:IsA("IntValue")) and isAmmoKey(d.Name) then
                        if not SPH.originals[d] then SPH.originals[d] = d.Value end
                        if d.Value < SPH.originals[d] then d.Value = SPH.originals[d] end
                    end
                end
                for attr, val in pairs(s2:GetAttributes()) do
                    if type(val) == "number" and isAmmoKey(attr) then
                        local key = tostring(s2) .. "." .. attr
                        if not SPH.originals[key] then SPH.originals[key] = val end
                        if val < SPH.originals[key] then
                            pcall(function() s2:SetAttribute(attr, SPH.originals[key]) end)
                        end
                    end
                end
            end)
            table.insert(SPH.conns, conn)
        end
    end

    local function unhookSPH()
        for _, c in ipairs(SPH.conns) do pcall(function() c:Disconnect() end) end
        SPH.conns = {}
        SPH.patchedTools = {}
        for k, v in pairs(SPH.originals) do
            if typeof(k) == "Instance" then
                pcall(function() k.Value = v end)
            end
        end
        SPH.originals = {}
        Config.SPH.Enabled = false
    end

    local function hookSPHCharacter(char)
        char.ChildAdded:Connect(function(c)
            if c:IsA("Tool") and Config.SPH.Enabled then
                task.wait(0.15)
                patchTool(c)
            end
        end)
        for _, c in ipairs(char:GetChildren()) do
            if c:IsA("Tool") and Config.SPH.Enabled then patchTool(c) end
        end
    end
    if LP.Character then hookSPHCharacter(LP.Character) end
    LP.CharacterAdded:Connect(hookSPHCharacter)

    -- ═══════════════ CHECKPOINT ═══════════════
    local function getCheckpoints()
        local cps = {}
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and (v.Name:lower():find("checkpoint") or v.Name:lower():find("spawn")) then
                table.insert(cps, v)
            end
        end
        return cps
    end
    local function saveCheckpoint()
        local char = LP.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            Config.Checkpoint.SavedCFrame = char.HumanoidRootPart.CFrame
            Library:Notify("Checkpoint", "Saved!", 2)
        end
    end
    local function tpCheckpoint()
        local char = LP.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        if Config.Checkpoint.SavedCFrame then
            char.HumanoidRootPart.CFrame = Config.Checkpoint.SavedCFrame
            Library:Notify("Checkpoint", "Teleported to saved", 2)
            return
        end
        local cps = getCheckpoints()
        if #cps == 0 then Library:Notify("Checkpoint", "None found", 2) return end
        char.HumanoidRootPart.CFrame = cps[1].CFrame + Vector3.new(0, 5, 0)
        Library:Notify("Checkpoint", "Teleported to: " .. cps[1].Name, 2)
    end

    -- ═══════════════ PLAYER TRACKER ═══════════════
    local trackerGui, trackerRows = nil, {}
    local function initTracker()
        if trackerGui then return end
        trackerGui = Instance.new("ScreenGui")
        trackerGui.Name = "."; trackerGui.ResetOnSpawn = false
        trackerGui.IgnoreGuiInset = true; trackerGui.DisplayOrder = 99
        trackerGui.Parent = HIDDEN

        local frame = Instance.new("Frame")
        frame.Size = UDim2.fromOffset(220, 300)
        frame.Position = UDim2.new(0, 10, 0.5, -150)
        frame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
        frame.BackgroundTransparency = 0.15
        frame.BorderSizePixel = 0
        frame.Parent = trackerGui
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = frame
        local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(50, 50, 70); s.Parent = frame

        local title = Instance.new("TextLabel")
        title.Text = "Players"
        title.Font = Enum.Font.GothamBold; title.TextSize = 13
        title.TextColor3 = Color3.fromRGB(240, 240, 250)
        title.BackgroundTransparency = 1
        title.Size = UDim2.new(1, 0, 0, 24)
        title.Parent = frame

        local list = Instance.new("ScrollingFrame")
        list.Size = UDim2.new(1, -12, 1, -30)
        list.Position = UDim2.fromOffset(6, 26)
        list.BackgroundTransparency = 1; list.BorderSizePixel = 0
        list.ScrollBarThickness = 2
        list.ScrollBarImageColor3 = Color3.fromRGB(138, 92, 246)
        list.CanvasSize = UDim2.new(0, 0, 0, 0)
        list.AutomaticCanvasSize = Enum.AutomaticSize.Y
        list.Parent = frame
        local ll = Instance.new("UIListLayout")
        ll.Padding = UDim.new(0, 2); ll.Parent = list

        trackerGui.Frame = frame
        trackerGui.List = list
    end

    local function updateTracker()
        if not Config.Tracker.Enabled then
            if trackerGui then trackerGui.Frame.Visible = false end
            return
        end
        initTracker()
        if not trackerGui then return end
        trackerGui.Frame.Visible = true

        local active = {}
        local cam = getCamera()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then
                local ch = plr.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                if hum and hrp and cam and hum.Health > 0 then
                    active[plr] = {
                        hp = hum.Health, maxhp = hum.MaxHealth,
                        dist = (hrp.Position - cam.CFrame.Position).Magnitude,
                        visible = canSee(ch:FindFirstChild("Head"), ch),
                    }
                end
            end
        end

        for plr, row in pairs(trackerRows) do
            if not active[plr] then row:Destroy(); trackerRows[plr] = nil end
        end

        for plr, info in pairs(active) do
            local row = trackerRows[plr]
            if not row then
                row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 26)
                row.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
                row.BorderSizePixel = 0
                row.Parent = trackerGui.List
                local rc = Instance.new("UICorner"); rc.CornerRadius = UDim.new(0, 4); rc.Parent = row
                local nm = Instance.new("TextLabel")
                nm.Name = "Name"; nm.BackgroundTransparency = 1
                nm.Font = Enum.Font.GothamMedium; nm.TextSize = 11
                nm.TextColor3 = Color3.fromRGB(240, 240, 250)
                nm.TextXAlignment = Enum.TextXAlignment.Left
                nm.Size = UDim2.new(1, -8, 0, 13)
                nm.Position = UDim2.fromOffset(6, 1); nm.Parent = row
                local info2 = Instance.new("TextLabel")
                info2.Name = "Info"; info2.BackgroundTransparency = 1
                info2.Font = Enum.Font.Code; info2.TextSize = 10
                info2.TextColor3 = Color3.fromRGB(150, 150, 165)
                info2.TextXAlignment = Enum.TextXAlignment.Left
                info2.Size = UDim2.new(1, -8, 0, 11)
                info2.Position = UDim2.fromOffset(6, 14); info2.Parent = row
                trackerRows[plr] = row
            end
            local nm = row:FindFirstChild("Name")
            local info2 = row:FindFirstChild("Info")
            if nm then nm.Text = plr.Name end
            if info2 then
                local vis = info.visible and "V" or "H"
                local col = info.visible and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(255, 60, 60)
                info2.Text = string.format("[%s] %dHP %dstuds", vis, math.floor(info.hp), math.floor(info.dist))
                info2.TextColor3 = col
            end
        end
    end

    -- ═══════════════ RADAR ═══════════════
    local radarGui, radarDots = nil, {}
    local function initRadar()
        if radarGui then return end
        radarGui = Instance.new("ScreenGui")
        radarGui.Name = "."; radarGui.ResetOnSpawn = false
        radarGui.IgnoreGuiInset = true; radarGui.DisplayOrder = 98
        radarGui.Parent = HIDDEN
        local frame = Instance.new("Frame")
        frame.Size = UDim2.fromOffset(Config.Radar.Size, Config.Radar.Size)
        frame.Position = UDim2.new(1, -Config.Radar.Size - 10, 1, -Config.Radar.Size - 10)
        frame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
        frame.BackgroundTransparency = 0.3
        frame.BorderSizePixel = 0
        frame.Parent = radarGui
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(1, 0); c.Parent = frame
        local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(138, 92, 246); s.Thickness = 2; s.Parent = frame
        radarGui.Frame = frame
    end

    local function updateRadar()
        if not Config.Radar.Enabled then
            if radarGui then radarGui.Frame.Visible = false end
            return
        end
        initRadar()
        if not radarGui then return end
        radarGui.Frame.Visible = true
        radarGui.Frame.Size = UDim2.fromOffset(Config.Radar.Size, Config.Radar.Size)
        radarGui.Frame.Position = UDim2.new(1, -Config.Radar.Size - 10, 1, -Config.Radar.Size - 10)

        local myChar = LP.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local cam = getCamera()
        if not myHrp or not cam then return end
        local myLook = cam.CFrame.LookVector
        local myRight = cam.CFrame.RightVector
        local range = Config.Radar.Range
        local size = Config.Radar.Size

        local active = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local rel = hrp.Position - myHrp.Position
                    local x = rel:Dot(myRight)
                    local y = rel:Dot(myLook)
                    if rel.Magnitude <= range then
                        active[plr] = { x = x / range * (size / 2), y = -y / range * (size / 2) }
                    end
                end
            end
        end

        for plr, dot in pairs(radarDots) do
            if not active[plr] then dot:Destroy(); radarDots[plr] = nil end
        end
        for plr, pos in pairs(active) do
            local dot = radarDots[plr]
            if not dot then
                dot = Instance.new("Frame")
                dot.Size = UDim2.fromOffset(6, 6)
                dot.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
                dot.BorderSizePixel = 0
                dot.Parent = radarGui.Frame
                local dc = Instance.new("UICorner"); dc.CornerRadius = UDim.new(1, 0); dc.Parent = dot
                radarDots[plr] = dot
            end
            dot.Position = UDim2.new(0.5, pos.x - 3, 0.5, pos.y - 3)
        end
    end

    -- ═══════════════ CROSSHAIR ═══════════════
    local crossLines = {}
    local function updateCrosshair()
        if not HAS_DRAWING then return end
        if not Config.Crosshair.Enabled then
            for _, l in pairs(crossLines) do l.Visible = false end
            return
        end
        if #crossLines == 0 then
            for i = 1, 4 do
                local l = Drawing.new("Line")
                l.Thickness = 1; l.Transparency = 1
                crossLines[i] = l
            end
        end
        local cam = getCamera()
        if not cam then return end
        local cx = cam.ViewportSize.X / 2
        local cy = cam.ViewportSize.Y / 2
        local s = Config.Crosshair.Size
        local col = Config.Crosshair.Color
        crossLines[1].From = Vector2.new(cx - s, cy); crossLines[1].To = Vector2.new(cx - 2, cy)
        crossLines[2].From = Vector2.new(cx + 2, cy); crossLines[2].To = Vector2.new(cx + s, cy)
        crossLines[3].From = Vector2.new(cx, cy - s); crossLines[3].To = Vector2.new(cx, cy - 2)
        crossLines[4].From = Vector2.new(cx, cy + 2); crossLines[4].To = Vector2.new(cx, cy + s)
        for _, l in ipairs(crossLines) do l.Visible = true; l.Color = col end
    end

    -- ═══════════════ STATS ═══════════════
    local statsGui = nil
    local function initStats()
        if statsGui then return end
        statsGui = Instance.new("ScreenGui")
        statsGui.Name = "."; statsGui.ResetOnSpawn = false
        statsGui.IgnoreGuiInset = true; statsGui.DisplayOrder = 97
        statsGui.Parent = HIDDEN
        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.Code; lbl.TextSize = 12
        lbl.TextColor3 = Color3.fromRGB(200, 200, 220)
        lbl.TextStrokeTransparency = 0
        lbl.Size = UDim2.fromOffset(200, 20)
        lbl.Position = UDim2.new(1, -210, 0, 10)
        lbl.TextXAlignment = Enum.TextXAlignment.Right
        lbl.Parent = statsGui
        statsGui.Label = lbl
    end

    local fpsFrames, fpsTime = 0, 0
    local function updateStats(dt)
        if not Config.Stats.Enabled then
            if statsGui then statsGui.Label.Visible = false end
            return
        end
        initStats()
        if not statsGui then return end
        statsGui.Label.Visible = true
        fpsFrames = fpsFrames + 1
        fpsTime = fpsTime + dt
        if fpsTime >= 0.5 then
            local fps = math.floor(fpsFrames / fpsTime)
            local ping = 0
            pcall(function()
                ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            statsGui.Label.Text = string.format("FPS %d | Ping %d", fps, ping)
            fpsFrames = 0; fpsTime = 0
        end
    end

    -- ═══════════════ DAMAGE LOG ═══════════════
    local dmgGui, dmgLines = nil, {}
    local function addDamageLine(text)
        if not Config.DamageLog.Enabled then return end
        if not dmgGui then
            dmgGui = Instance.new("ScreenGui")
            dmgGui.Name = "."; dmgGui.ResetOnSpawn = false
            dmgGui.IgnoreGuiInset = true; dmgGui.DisplayOrder = 96
            dmgGui.Parent = HIDDEN
            local holder = Instance.new("Frame")
            holder.BackgroundTransparency = 1
            holder.Size = UDim2.fromOffset(300, 200)
            holder.Position = UDim2.new(0.5, -150, 0, 100)
            holder.Parent = dmgGui
            local ll = Instance.new("UIListLayout")
            ll.Padding = UDim.new(0, 2); ll.Parent = holder
            dmgGui.Holder = holder
        end
        if not dmgGui then return end
        local lbl = Instance.new("TextLabel")
        lbl.Text = text
        lbl.Font = Enum.Font.Code; lbl.TextSize = 13
        lbl.TextColor3 = Color3.fromRGB(255, 100, 100)
        lbl.TextStrokeTransparency = 0
        lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.new(1, 0, 0, 16)
        lbl.Parent = dmgGui.Holder
        table.insert(dmgLines, lbl)
        while #dmgLines > Config.DamageLog.MaxLines do
            local old = table.remove(dmgLines, 1)
            if old then old:Destroy() end
        end
        task.delay(3, function()
            if lbl and lbl.Parent then
                local tw = Tween:Create(lbl, TweenInfo.new(0.5), { TextTransparency = 1, TextStrokeTransparency = 1 })
                tw:Play()
                tw.Completed:Connect(function() lbl:Destroy() end)
            end
        end)
    end

    local function hookDamage()
        local function watch(char)
            local hum = char:WaitForChild("Humanoid", 5)
            if not hum then return end
            local lastHP = hum.Health
            hum.HealthChanged:Connect(function(newHP)
                local diff = lastHP - newHP
                if diff > 0 then addDamageLine(string.format("-%d HP", math.floor(diff))) end
                lastHP = newHP
            end)
        end
        if LP.Character then watch(LP.Character) end
        LP.CharacterAdded:Connect(watch)
    end
    hookDamage()

    -- ═══════════════ RENDER LOOP (ESP/Tracker/Radar) ═══════════════
    RunService.RenderStepped:Connect(function(dt)
        updateStats(dt)
        updateCrosshair()
        if Config.ESP.Enabled then
            if Config.ESP.UseDrawing then renderDrawing() else renderInstance() end
        end
        updateTracker()
        updateRadar()
    end)

    -- ═══════════════ UI ═══════════════
    local Tabs = {
        ESP = Window:AddTab("ESP", "eye"),
        Combat = Window:AddTab("Combat", "crosshair"),
        Visual = Window:AddTab("Visual", "monitor"),
        Misc = Window:AddTab("Misc", "settings"),
    }

    -- [FIX A] Безопасное создание Groupbox
    local function safeGroupbox(tab, name, side)
        local ok, gb = pcall(function()
            if side == "left" then return tab:AddLeftGroupbox(name)
            else return tab:AddRightGroupbox(name) end
        end)
        if ok and gb then return gb end
        warn("[UT] Groupbox failed:", name, side)
        ok, gb = pcall(function() return tab:AddLeftGroupbox(name .. "_fb") end)
        if ok and gb then return gb end
        return nil
    end

    -- ── ESP ──
    local EspBox = safeGroupbox(Tabs.ESP, "Visuals", "left")
    if EspBox then
        EspBox:AddToggle("esp_en", { Text = "ESP Enabled", Default = true,
            Callback = function(v)
                Config.ESP.Enabled = v
                if v then
                    if Config.ESP.UseDrawing then renderDrawing() else renderInstance() end
                end
            end })
        EspBox:AddDropdown("esp_style", { Text = "Box Style", Default = "Box",
            Values = { "Box", "Corner", "Filled", "Circle", "Brackets" },
            Callback = function(v) Config.ESP.BoxStyle = v end })
        EspBox:AddLabel("Visible Color"):AddColorPicker("esp_vc", {
            Default = Color3.fromRGB(0, 255, 120),
            Callback = function(c) Config.ESP.VisibleColor = c end })
        EspBox:AddLabel("Hidden Color"):AddColorPicker("esp_hc", {
            Default = Color3.fromRGB(255, 60, 60),
            Callback = function(c) Config.ESP.HiddenColor = c end })
        EspBox:AddToggle("esp_hp", { Text = "Show Health", Default = true,
            Callback = function(v) Config.ESP.ShowHealth = v end })
        EspBox:AddToggle("esp_nm", { Text = "Show Name", Default = true,
            Callback = function(v) Config.ESP.ShowName = v end })
        EspBox:AddToggle("esp_dist_t", { Text = "Show Distance", Default = true,
            Callback = function(v) Config.ESP.ShowDistance = v end })
        EspBox:AddToggle("esp_skel", { Text = "Skeleton", Default = true,
            Callback = function(v) Config.ESP.ShowSkeleton = v end })
        EspBox:AddToggle("esp_head", { Text = "Head Dot", Default = true,
            Callback = function(v) Config.ESP.ShowHeadDot = v end })
        EspBox:AddToggle("esp_tracer", { Text = "Tracer Lines", Default = false,
            Callback = function(v) Config.ESP.ShowTracer = v end })
        EspBox:AddDropdown("esp_tracer_origin", { Text = "Tracer Origin", Default = "Bottom",
            Values = { "Bottom", "Center" },
            Callback = function(v) Config.ESP.TracerOrigin = v end })
        EspBox:AddToggle("esp_viewdir", { Text = "View Direction", Default = false,
            Callback = function(v) Config.ESP.ShowViewDir = v end })
        EspBox:AddToggle("esp_speed", { Text = "Show Speed", Default = false,
            Callback = function(v) Config.ESP.ShowSpeed = v end })
        EspBox:AddToggle("esp_weapon", { Text = "Show Weapon", Default = true,
            Callback = function(v) Config.ESP.ShowWeapon = v end })
        EspBox:AddToggle("esp_fade", { Text = "Distance Fade", Default = true,
            Callback = function(v) Config.ESP.DistanceFade = v end })
    end

    local EspRight = safeGroupbox(Tabs.ESP, "Settings", "right")
    if EspRight then
        EspRight:AddToggle("esp_inv", { Text = "Show Inventory", Default = false,
            Callback = function(v) Config.ESP.ShowInventory = v end })
        EspRight:AddSlider("esp_invmax", { Text = "Max Inventory Lines", Default = 10, Min = 1, Max = 30,
            Rounding = 0, Suffix = " lines",
            Callback = function(v) Config.ESP.MaxInvLines = v end })
        EspRight:AddInput("esp_filter", { Text = "Filter Inventory (comma)", Default = "",
            Placeholder = "Beans, Water", Finished = false,
            Callback = function(v) Config.ESP.InventoryFilter = v end })
        EspRight:AddDropdown("esp_font", { Text = "ESP Font", Default = "GothamBold",
            Values = { "GothamBold", "Gotham", "Code", "Arial", "SourceSans", "SourceSansBold", "Cartoon", "Fantasy", "Sci-Fi" },
            Callback = function(v) Config.ESP.Font = Enum.Font[v] end })
        EspRight:AddSlider("esp_dist", { Text = "Max Distance", Default = 2000, Min = 0, Max = 5000,
            Rounding = 0, Suffix = " studs",
            Callback = function(v) Config.ESP.MaxDistance = v end })
        EspRight:AddSlider("esp_rad", { Text = "Corner Radius", Default = 6, Min = 0, Max = 20,
            Rounding = 0, Suffix = " px",
            Callback = function(v) Config.ESP.CornerRadius = v end })
        EspRight:AddSlider("esp_fill_trans", { Text = "Fill Transparency", Default = 0.6, Min = 0, Max = 1,
            Rounding = 1, Suffix = " alpha",
            Callback = function(v) Config.ESP.FillTransparency = v end })
        EspRight:AddToggle("esp_corner_mode", { Text = "Instance Mode (UICorner)", Default = false,
            Callback = function(v)
                Config.ESP.UseDrawing = not v
                for _, d in pairs(dPool) do
                    for k, o in pairs(d) do
                        if k == "skeleton" or k == "corners" then
                            for _, l in pairs(o) do pcall(function() l:Remove() end) end
                        else
                            pcall(function() o:Remove() end)
                        end
                    end
                end
                dPool = {}
                for _, i in pairs(iPool) do i.holder:Destroy() end
                iPool = {}
                for _, p in ipairs(Players:GetPlayers()) do sync(p) end
                if Config.ESP.Enabled then
                    if Config.ESP.UseDrawing then renderDrawing() else renderInstance() end
                end
            end })
    end

    -- ── Combat ──
    local AimBox = safeGroupbox(Tabs.Combat, "Aimbot", "left")
    if AimBox then
        AimBox:AddToggle("aim_en", { Text = "Aimbot", Default = false,
            Callback = function(v) Config.Aimbot.Enabled = v end })
        AimBox:AddToggle("aim_silent", { Text = "Silent Aim (SPH)", Default = false,
            Callback = function(v) Config.Aimbot.Silent = v end })
        AimBox:AddKeyPicker("aim_key", { Text = "Aim Key", Default = "Q", Mode = "Hold",
            Callback = function(k) pcall(function() Config.Aimbot.AimKey = Enum.KeyCode[k] end) end })
        AimBox:AddDropdown("aim_mode", { Text = "Aim Mode", Default = "Hold",
            Values = { "Hold", "Toggle" },
            Callback = function(v) Config.Aimbot.AimMode = v end })
        AimBox:AddDropdown("aim_priority", { Text = "Priority", Default = "FOV",
            Values = { "FOV", "Distance", "HP" },
            Callback = function(v) Config.Aimbot.Priority = v end })
        AimBox:AddDropdown("aim_part", { Text = "Target Part", Default = "Head",
            Values = { "Head", "HumanoidRootPart", "UpperTorso", "LowerTorso" },
            Callback = function(v) Config.Aimbot.TargetPart = v end })
        AimBox:AddToggle("aim_sticky", { Text = "Sticky Target", Default = true,
            Callback = function(v) Config.Aimbot.Sticky = v end })
        AimBox:AddToggle("aim_pred", { Text = "Prediction", Default = true,
            Callback = function(v) Config.Aimbot.Prediction = v end })
        AimBox:AddSlider("aim_bspeed", { Text = "Bullet Speed", Default = 1500, Min = 100, Max = 5000,
            Rounding = 0, Suffix = " studs/s",
            Callback = function(v) Config.Aimbot.BulletSpeed = v end })
        AimBox:AddToggle("aim_hum", { Text = "Humanize (jitter)", Default = true,
            Callback = function(v) Config.Aimbot.Humanize = v end })
        AimBox:AddSlider("aim_jit", { Text = "Jitter Amount", Default = 0.5, Min = 0, Max = 3,
            Rounding = 1, Callback = function(v) Config.Aimbot.Jitter = v end })
        AimBox:AddToggle("aim_distsmooth", { Text = "Distance-based Smoothness", Default = true,
            Callback = function(v) Config.Aimbot.DistanceSmooth = v end })
        AimBox:AddToggle("aim_team", { Text = "Team Check", Default = true,
            Callback = function(v) Config.Aimbot.TeamCheck = v end })
        AimBox:AddToggle("aim_vis", { Text = "Visible Only", Default = true,
            Callback = function(v) Config.Aimbot.VisibleOnly = v end })
        AimBox:AddSlider("aim_smooth", { Text = "Smoothness", Default = 0.15, Min = 0.01, Max = 1,
            Rounding = 2, Callback = function(v) Config.Aimbot.Smoothness = v end })
        AimBox:AddSlider("aim_fov", { Text = "FOV", Default = 250, Min = 10, Max = 800,
            Rounding = 0, Suffix = " px",
            Callback = function(v) Config.Aimbot.FOV = v end })
        AimBox:AddToggle("aim_fovshow", { Text = "Show FOV Circle", Default = true,
            Callback = function(v) Config.Aimbot.ShowFOV = v end })
        AimBox:AddLabel("FOV Color"):AddColorPicker("aim_fovc", {
            Default = Color3.fromRGB(255, 255, 255),
            Callback = function(c) Config.Aimbot.FOVColor = c end })
        AimBox:AddToggle("aim_ignore", { Text = "Ignore Friends", Default = true,
            Callback = function(v) Config.Aimbot.IgnoreFriends = v end })
        AimBox:AddInput("aim_friends", { Text = "Friend List (comma)", Default = "",
            Placeholder = "Architect, Noob123", Finished = false,
            Callback = function(v) Config.Aimbot.FriendList = v end })
    end

    local HitBox = safeGroupbox(Tabs.Combat, "Hitbox", "right")
    if HitBox then
        HitBox:AddToggle("hb_en", { Text = "Hitbox Expander", Default = false,
            Callback = function(v)
                Config.Hitbox.Enabled = v
                if v then StartHitbox() else StopHitbox() end
            end })
        HitBox:AddSlider("hb_size", { Text = "Hitbox Size", Default = 5, Min = 1, Max = 20,
            Rounding = 0, Suffix = " studs",
            Callback = function(v) Config.Hitbox.Size = v end })
    end

    -- ── Visual ──
    local OverBox = safeGroupbox(Tabs.Visual, "Overlay", "left")
    if OverBox then
        OverBox:AddToggle("vis_tracker", { Text = "Player Tracker", Default = true,
            Callback = function(v) Config.Tracker.Enabled = v end })
        OverBox:AddToggle("vis_radar", { Text = "Radar", Default = false,
            Callback = function(v) Config.Radar.Enabled = v end })
        OverBox:AddSlider("vis_radar_size", { Text = "Radar Size", Default = 150, Min = 100, Max = 300,
            Rounding = 0, Suffix = " px",
            Callback = function(v) Config.Radar.Size = v end })
        OverBox:AddSlider("vis_radar_range", { Text = "Radar Range", Default = 300, Min = 50, Max = 1000,
            Rounding = 0, Suffix = " studs",
            Callback = function(v) Config.Radar.Range = v end })
        OverBox:AddToggle("vis_cross", { Text = "Custom Crosshair", Default = false,
            Callback = function(v) Config.Crosshair.Enabled = v end })
        OverBox:AddSlider("vis_cross_size", { Text = "Crosshair Size", Default = 10, Min = 4, Max = 30,
            Rounding = 0, Suffix = " px",
            Callback = function(v) Config.Crosshair.Size = v end })
        OverBox:AddLabel("Crosshair Color"):AddColorPicker("vis_cross_col", {
            Default = Color3.fromRGB(255, 255, 255),
            Callback = function(c) Config.Crosshair.Color = c end })
        OverBox:AddToggle("vis_stats", { Text = "FPS / Ping Stats", Default = true,
            Callback = function(v) Config.Stats.Enabled = v end })
        OverBox:AddToggle("vis_dmg", { Text = "Damage Log", Default = true,
            Callback = function(v) Config.DamageLog.Enabled = v end })
    end

    local CamBox = safeGroupbox(Tabs.Visual, "Camera", "right")
    if CamBox then
        CamBox:AddToggle("vis_fullbright", { Text = "Fullbright", Default = false,
            Callback = function(v)
                Config.Visual.Fullbright = v
                if v then
                    Lighting.Ambient = Color3.new(1, 1, 1)
                    Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                    Lighting.Brightness = 2
                    Lighting.ClockTime = 14
                    Lighting.FogEnd = 1e6
                    Lighting.GlobalShadows = false
                end
            end })
        CamBox:AddSlider("vis_zoom", { Text = "Camera FOV", Default = 70, Min = 30, Max = 120,
            Rounding = 0, Suffix = "°",
            Callback = function(v)
                Config.Visual.Zoom = v
                local cam = getCamera()
                if cam and not Config.Visual.ThirdPerson then cam.FieldOfView = v end
            end })
        CamBox:AddToggle("vis_third", { Text = "Third Person", Default = false,
            Callback = function(v)
                Config.Visual.ThirdPerson = v
                local cam = getCamera()
                if v then
                    LP.CameraMaxZoomDistance = 20
                    LP.CameraMinZoomDistance = 20
                    if cam then cam.FieldOfView = Config.Visual.Zoom end
                else
                    LP.CameraMaxZoomDistance = 128
                    LP.CameraMinZoomDistance = 0.5
                    if cam then cam.FieldOfView = 70 end
                end
            end })
    end

    local PresetBox = safeGroupbox(Tabs.Visual, "Presets", "left")
    if PresetBox then
        PresetBox:AddButton({ Text = "Legit (subtle)", Func = function()
            Config.Aimbot.Silent = false
            Config.Aimbot.Smoothness = 0.08
            Config.Aimbot.FOV = 120
            Config.Aimbot.Humanize = true
            Config.Aimbot.Jitter = 0.8
            Config.Aimbot.VisibleOnly = true
            Config.ESP.BoxStyle = "Corner"
            Config.ESP.ShowSkeleton = false
            Config.ESP.ShowTracer = false
            Config.ESP.DistanceFade = true
            Library:Notify("Preset", "Legit applied", 3)
        end })
        PresetBox:AddButton({ Text = "Rage (max)", Func = function()
            Config.Aimbot.Silent = true
            Config.Aimbot.Smoothness = 1
            Config.Aimbot.FOV = 800
            Config.Aimbot.Humanize = false
            Config.Aimbot.VisibleOnly = false
            Config.Aimbot.Prediction = true
            Config.ESP.BoxStyle = "Filled"
            Config.ESP.ShowSkeleton = true
            Config.ESP.ShowTracer = true
            Config.ESP.DistanceFade = false
            Library:Notify("Preset", "Rage applied", 3)
        end })
        PresetBox:AddButton({ Text = "Streamproof", Func = function()
            Config.Aimbot.Silent = true
            Config.Aimbot.Smoothness = 0.3
            Config.Aimbot.FOV = 200
            Config.Aimbot.Humanize = true
            Config.Aimbot.ShowFOV = false
            Config.ESP.ShowTracer = false
            Config.ESP.ShowSkeleton = false
            Config.ESP.ShowInventory = false
            Config.Crosshair.Enabled = false
            Config.Tracker.Enabled = false
            Config.Radar.Enabled = false
            Config.Stats.Enabled = false
            Config.DamageLog.Enabled = false
            Library:Notify("Preset", "Streamproof applied", 3)
        end })
    end

    -- ── Misc ──
    local UtilBox = safeGroupbox(Tabs.Misc, "Utility", "left")
    if UtilBox then
        UtilBox:AddToggle("prompt_en", { Text = "Prompt Accelerator", Default = false,
            Callback = function(v)
                Config.Prompt.Enabled = v
                if v then StartPrompt() else StopPrompt() end
            end })
        UtilBox:AddSlider("prompt_dur", { Text = "Hold Duration", Default = 0.1, Min = 0, Max = 5,
            Rounding = 2, Suffix = " s",
            Callback = function(v)
                Config.Prompt.Duration = v
                if Config.Prompt.Enabled then scanPrompts() end
            end })
        UtilBox:AddToggle("skill_en", { Text = "SkillCheck Tapper", Default = false,
            Callback = function(v)
                Config.SkillCheck.Enabled = v
                if v then startSkill() else stopSkill() end
            end })
        UtilBox:AddSlider("skill_pad", { Text = "SkillCheck Padding", Default = 0, Min = 0, Max = 50,
            Rounding = 0, Suffix = " px",
            Callback = function(v) Config.SkillCheck.Padding = v end })
        UtilBox:AddButton({ Text = "Save Checkpoint (F5)", Func = function() saveCheckpoint() end })
        UtilBox:AddButton({ Text = "Teleport Checkpoint (T)", Func = function() tpCheckpoint() end })
    end

    local WeaponBox = safeGroupbox(Tabs.Misc, "SPH Weapon", "right")
    if WeaponBox then
        WeaponBox:AddToggle("sph_en", { Text = "Enable SPH Patcher", Default = false,
            Callback = function(v)
                Config.SPH.Enabled = v
                if v then
                    local char = LP.Character
                    if char then
                        for _, c in ipairs(char:GetChildren()) do
                            if c:IsA("Tool") then patchTool(c) end
                        end
                    end
                else
                    unhookSPH()
                end
            end })
        WeaponBox:AddToggle("sph_recoil", { Text = "No Recoil (WeaponStats)", Default = true,
            Callback = function(v) Config.SPH.NoRecoil = v end })
        WeaponBox:AddToggle("sph_spread", { Text = "No Spread", Default = true,
            Callback = function(v) Config.SPH.NoSpread = v end })
        WeaponBox:AddToggle("sph_ammo", { Text = "Infinite Ammo", Default = true,
            Callback = function(v) Config.SPH.InfiniteAmmo = v end })
        WeaponBox:AddToggle("norecoil_cam", { Text = "No Recoil (CameraController)", Default = false,
            Callback = function(v)
                Config.NoRecoil.Enabled = v
                if v then applyNoRecoil() else removeNoRecoil() end
            end })
    end

    local function doPanic()
        Config.ESP.Enabled = false
        Config.Aimbot.Enabled = false
        Config.Hitbox.Enabled = false
        Config.Prompt.Enabled = false
        Config.SkillCheck.Enabled = false
        Config.NoRecoil.Enabled = false
        Config.SPH.Enabled = false
        Config.Tracker.Enabled = false
        Config.Radar.Enabled = false
        Config.Crosshair.Enabled = false
        Config.Stats.Enabled = false
        Config.DamageLog.Enabled = false
        for _, d in pairs(dPool) do
            for k, o in pairs(d) do
                if k == "skeleton" or k == "corners" then
                    for _, l in pairs(o) do pcall(function() l:Remove() end) end
                else
                    pcall(function() o:Remove() end)
                end
            end
        end
        dPool = {}
        for _, i in pairs(iPool) do i.holder:Destroy() end
        iPool = {}
        if iGui then iGui:Destroy(); iGui = nil end
        if trackerGui then trackerGui:Destroy(); trackerGui = nil end
        if radarGui then radarGui:Destroy(); radarGui = nil end
        if statsGui then statsGui:Destroy(); statsGui = nil end
        if dmgGui then dmgGui:Destroy(); dmgGui = nil end
        if fovCircle then fovCircle:Remove(); fovCircle = nil end
        for _, l in pairs(crossLines) do pcall(function() l:Remove() end) end
        crossLines = {}
        StopHitbox()
        StopPrompt()
        stopSkill()
        removeNoRecoil()
        unhookSPH()
        pcall(function() RunService:UnbindFromRenderStep(AIM_STEP_NAME) end)
    end

    local PanicBox = safeGroupbox(Tabs.Misc, "Panic", "left")
    if PanicBox then
        PanicBox:AddButton({ Text = "Panic (RightShift)", Func = function()
            doPanic()
            pcall(function() Library:Destroy() end)
        end })
    end

    -- ═══════════════ MANAGERS ═══════════════
    if okTM and ThemeManager then
        pcall(function()
            ThemeManager:SetLibrary(Library)
            ThemeManager:SetFolder("UT_Obsidian")
        end)
    end
    if okSM and SaveManager then
        pcall(function()
            SaveManager:SetLibrary(Library)
            SaveManager:IgnoreThemeSettings()
            SaveManager:SetFolder("UT_Obsidian/Configs")
            SaveManager:BuildConfigSection(Tabs.Misc)
        end)
    end
    if okTM and ThemeManager then
        pcall(function() ThemeManager:ApplyToTab(Tabs.Misc) end)
    end

    -- ═══════════════ PANIC KEY ═══════════════
    UIS.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            doPanic()
            pcall(function() Library:Destroy() end)
        end
        if input.KeyCode == Enum.KeyCode.F5 then saveCheckpoint() end
        if input.KeyCode == Enum.KeyCode.T then tpCheckpoint() end
    end)

    task.defer(function()
        pcall(function() Library:Notify("Unknown Threat", "v23 | All-in-One loaded", 5) end)
    end)
end

-- ═══════════════ KEY SYSTEM ═══════════════
local keyGui, box, btn, status = showKeyGate()
local authDone = false
local function tryAuth()
    if authDone then return end
    if box.Text == "123" then
        authDone = true
        status.Text = "Success! Loading..."
        status.TextColor3 = Color3.fromRGB(80, 255, 80)
        task.wait(0.3)
        keyGui:Destroy()
        local ok, err = pcall(loadMain)
        if not ok then warn("[UT] loadMain error:", err) end
    else
        box.Text = ""
        box.PlaceholderText = "Invalid key!"
        status.Text = "Неверный ключ. Попробуй 123."
    end
end
btn.MouseButton1Click:Connect(tryAuth)
box.FocusLost:Connect(function(enter) if enter then tryAuth() end end)
