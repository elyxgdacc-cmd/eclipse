local Players, Lighting, RunService, TweenService, UIS, HttpService, StarterGui, SoundService = game:GetService("Players"), game:GetService("Lighting"), game:GetService("RunService"), game:GetService("TweenService"), game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("StarterGui"), game:GetService("SoundService")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera
local PG = LP:WaitForChild("PlayerGui")
if PG:FindFirstChild("ModernPanelUI") then PG.ModernPanelUI:Destroy() end

local function Notify(title, text, duration)
	pcall(function() StarterGui:SetCore("SendNotification", { Title = title, Text = text, Duration = duration or 3 }) end)
end
local function PlaySound(id, vol)
	pcall(function()
		local s = Instance.new("Sound", SoundService)
		s.SoundId = "rbxassetid://" .. tostring(id); s.Volume = vol or 0.5; s:Play()
		s.Ended:Connect(function() s:Destroy() end)
	end)
end

Notify("Modern Panel", "Loading script...", 2)
PlaySound(4590662766, 0.4)

local C = { Acc = Color3.fromRGB(56, 189, 248), Main = Color3.fromRGB(16, 18, 24), Side = Color3.fromRGB(22, 25, 34), Btn = Color3.fromRGB(30, 34, 46), Hov = Color3.fromRGB(40, 46, 62), Txt = Color3.fromRGB(241, 245, 249), Mut = Color3.fromRGB(148, 163, 184), Brd = Color3.fromRGB(45, 52, 70), Dng = Color3.fromRGB(239, 68, 68), Suc = Color3.fromRGB(34, 197, 94), Wht = Color3.fromRGB(255, 255, 255), Drk = Color3.fromRGB(16, 18, 24) }
local TI = { H = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), E = TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), S = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), X = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In), G = TweenInfo.new(0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), D = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out) }

local function N(cls, props, par, r, brd)
	local o = Instance.new(cls)
	for k, v in pairs(props) do o[k] = v end
	if r then local c = Instance.new("UICorner", o); c.CornerRadius = typeof(r) == "UDim" and r or UDim.new(0, r) end
	if brd then local s = Instance.new("UIStroke", o); s.Color = brd; s.Thickness = 1.5; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end
	if par then o.Parent = par end
	return o
end
local function Tw(o, ti, p) local t = TweenService:Create(o, ti, p); t:Play(); return t end

local anim, sPos = false, UDim2.new(0.5, 0, 0.5, 0)
local Gui = N("ScreenGui", { Name = "ModernPanelUI", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, PG)
local OverlayLayer = N("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1 }, Gui)

local Pill = N("TextButton", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.06, 0, 0.14, 0), Size = UDim2.new(0, 86, 0, 34), BackgroundColor3 = C.Side, Text = "OPEN", TextColor3 = C.Acc, TextSize = 12, Font = Enum.Font.GothamBold, AutoButtonColor = false, Visible = false, ZIndex = 10 }, Gui, UDim.new(1, 0), C.Acc)
local PScale = N("UIScale", { Scale = 0 }, Pill)
local Main = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = sPos, Size = UDim2.new(0, 440, 0, 300), BackgroundColor3 = C.Main, ClipsDescendants = true, Active = true, ZIndex = 5 }, Gui, 14)
local MScale, MStroke = N("UIScale", { Scale = 0.85 }, Main), N("UIStroke", { Color = C.Brd, Thickness = 1.5 }, Main)

local Side = N("Frame", { Size = UDim2.new(0, 125, 1, 0), BackgroundColor3 = C.Side, BorderSizePixel = 0 }, Main, 14)
N("Frame", { Size = UDim2.new(0, 14, 1, 0), Position = UDim2.new(1, -14, 0, 0), BackgroundColor3 = C.Side, BorderSizePixel = 0 }, Side)
N("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, 0, 0, 0), BackgroundColor3 = C.Brd, BorderSizePixel = 0 }, Side)

local TabList = N("Frame", { Position = UDim2.new(0, 10, 0, 14), Size = UDim2.new(1, -20, 1, -28), BackgroundTransparency = 1 }, Side)
N("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, TabList)
local Area = N("Frame", { Position = UDim2.new(0, 138, 0, 44), Size = UDim2.new(1, -150, 1, -56), BackgroundTransparency = 1 }, Main)
local Ctrls = N("Frame", { Position = UDim2.new(1, -72, 0, 10), Size = UDim2.new(0, 60, 0, 26), BackgroundTransparency = 1, ZIndex = 6 }, Main)
N("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 6) }, Ctrls)

local function WinBtn(s, bg, fg)
	local b = N("TextButton", { Size = UDim2.new(0, 26, 0, 26), BackgroundColor3 = C.Btn, Text = s, TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false, ZIndex = 6 }, Ctrls, 7)
	b.MouseEnter:Connect(function() Tw(b, TI.H, { BackgroundColor3 = bg, TextColor3 = fg }) end)
	b.MouseLeave:Connect(function() Tw(b, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)
	return b
end
local MinBtn, CloseBtn = WinBtn("–", C.Hov, C.Txt), WinBtn("×", C.Dng, C.Wht)
local State, Controls = {}, {}
local function RegControl(id, defaultVal, setter) State[id] = defaultVal; Controls[id] = { Default = defaultVal, Set = setter } end

local Tabs = {}
local function Page()
	local p = N("ScrollingFrame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, ScrollBarThickness = 3, ScrollBarImageColor3 = C.Brd, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0 }, Area)
	N("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, p)
	N("UIPadding", { PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6) }, p)
	return p
end
local function SectionLabel(par, text)
	return N("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "  " .. string.upper(text), TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, par)
end
local function Tab(name, p)
	local b = N("TextButton", { Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, -14, 0, 0), BackgroundColor3 = C.Side, Text = "   " .. name, TextColor3 = C.Mut, TextTransparency = 1, BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, N("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1 }, TabList), 8)
	local ind = N("Frame", { Size = UDim2.new(0, 3, 0, 0), Position = UDim2.new(0, 0, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = C.Acc, BackgroundTransparency = 1, BorderSizePixel = 0 }, b, UDim.new(1, 0))
	table.insert(Tabs, { B = b, I = ind, P = p })
	local function Sel()
		for _, t in ipairs(Tabs) do t.P.Visible = false; Tw(t.B, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Mut }); Tw(t.I, TI.H, { BackgroundTransparency = 1, Size = UDim2.new(0, 3, 0, 0) }) end
		p.Visible = true; Tw(b, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Txt }); Tw(ind, TI.S, { BackgroundTransparency = 0, Size = UDim2.new(0, 3, 0, 16) })
	end
	b.MouseEnter:Connect(function() if not p.Visible then Tw(b, TI.H, { BackgroundColor3 = C.Hov }) end end)
	b.MouseLeave:Connect(function() if not p.Visible then Tw(b, TI.H, { BackgroundColor3 = C.Side }) end end)
	b.MouseButton1Click:Connect(Sel); return Sel
end
local function Toggle(par, id, tTxt, sTxt, cb, sm)
	local on, h = false, sm and 34 or 48
	local b = N("TextButton", { Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = C.Btn, Text = "", AutoButtonColor = false }, par, sm and 7 or 9)
	local t = N("TextLabel", { Size = UDim2.new(1, -55, 0, sm and h or 18), Position = UDim2.new(0, 12, 0, sm and 0 or 7), BackgroundTransparency = 1, Text = tTxt, TextColor3 = C.Txt, Font = sm and Enum.Font.GothamMedium or Enum.Font.GothamBold, TextSize = sm and 11 or 12, TextXAlignment = Enum.TextXAlignment.Left }, b)
	local s = not sm and N("TextLabel", { Size = UDim2.new(1, -55, 0, 14), Position = UDim2.new(0, 12, 0, 25), BackgroundTransparency = 1, Text = sTxt, TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, b)
	local g = N("TextLabel", { Size = UDim2.new(0, 36, 0, 20), Position = UDim2.new(1, -48, 0.5, -10), BackgroundTransparency = 1, Text = "OFF", TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = sm and 10 or 11, TextXAlignment = Enum.TextXAlignment.Right }, b)
	local function SetVal(v)
		v = v and true or false; if on == v then return end; on = v; State[id] = on; g.Text = on and "ON" or "OFF"
		Tw(b, TI.H, { BackgroundColor3 = on and C.Wht or C.Btn }); Tw(t, TI.H, { TextColor3 = on and C.Drk or C.Txt }); Tw(g, TI.H, { TextColor3 = on and C.Drk or C.Mut })
		if s then Tw(s, TI.H, { TextColor3 = on and Color3.fromRGB(71, 85, 105) or C.Mut }) end
		if cb then cb(on) end
	end
	if id then RegControl(id, false, SetVal) end
	b.MouseEnter:Connect(function() if not on then Tw(b, TI.H, { BackgroundColor3 = C.Hov }) end end)
	b.MouseLeave:Connect(function() if not on then Tw(b, TI.H, { BackgroundColor3 = C.Btn }) end end)
	b.MouseButton1Click:Connect(function() SetVal(not on) end)
end
local function Drop(par, tTxt, sTxt)
	local open = false
	local box = N("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = C.Side, ClipsDescendants = true }, par, 9, C.Brd)
	local hdr = N("TextButton", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = C.Btn, Text = "", AutoButtonColor = false }, box, 9)
	N("TextLabel", { Size = UDim2.new(1, -50, 0, 18), Position = UDim2.new(0, 12, 0, 7), BackgroundTransparency = 1, Text = tTxt, TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left }, hdr)
	local subL = N("TextLabel", { Size = UDim2.new(1, -50, 0, 14), Position = UDim2.new(0, 12, 0, 25), BackgroundTransparency = 1, Text = sTxt, TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, hdr)
	local chv = N("TextLabel", { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -34, 0.5, -12), BackgroundTransparency = 1, Text = "v", TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 13 }, hdr)
	local lst = N("Frame", { Position = UDim2.new(0, 8, 0, 54), Size = UDim2.new(1, -16, 0, 0), BackgroundTransparency = 1 }, box)
	local lay = N("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, lst)
	local function Sz() Tw(box, TI.D, { Size = UDim2.new(1, 0, 0, open and (62 + lay.AbsoluteContentSize.Y) or 48) }) end
	lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() if open then Sz() end end)
	hdr.MouseEnter:Connect(function() Tw(hdr, TI.H, { BackgroundColor3 = C.Hov }) end); hdr.MouseLeave:Connect(function() Tw(hdr, TI.H, { BackgroundColor3 = C.Btn }) end)
	hdr.MouseButton1Click:Connect(function() open = not open; Tw(chv, TI.D, { Rotation = open and 180 or 0, TextColor3 = open and C.Acc or C.Mut }); Sz() end)
	return lst, Sz, subL
end
local function Slider(par, id, txt, minV, maxV, defV, cb, cardMode)
	local val, sl = math.clamp(defV, minV, maxV), false
	local c = N("Frame", { Size = UDim2.new(1, 0, 0, cardMode and 48 or 44), BackgroundColor3 = C.Btn }, par, cardMode and 9 or 7)
	N("TextLabel", { Size = UDim2.new(0.65, 0, 0, 20), Position = UDim2.new(0, 12, 0, cardMode and 5 or 4), BackgroundTransparency = 1, Text = txt, TextColor3 = C.Txt, Font = cardMode and Enum.Font.GothamBold or Enum.Font.GothamMedium, TextSize = cardMode and 12 or 11, TextXAlignment = Enum.TextXAlignment.Left }, c)
	local vL = N("TextLabel", { Size = UDim2.new(0.35, -12, 0, 20), Position = UDim2.new(0.65, 0, 0, cardMode and 5 or 4), BackgroundTransparency = 1, Text = tostring(val), TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right }, c)
	local trk = N("TextButton", { Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, cardMode and 32 or 29), BackgroundColor3 = C.Side, Text = "", AutoButtonColor = false }, c, UDim.new(1, 0))
	local fil = N("Frame", { Size = UDim2.new((val - minV) / (maxV - minV), 0, 1, 0), BackgroundColor3 = C.Wht, BorderSizePixel = 0 }, trk, UDim.new(1, 0))
	local function SetVal(v)
		val = math.clamp(math.floor(v + 0.5), minV, maxV); State[id] = val; vL.Text = tostring(val)
		Tw(fil, TweenInfo.new(0.08), { Size = UDim2.new((val - minV) / (maxV - minV), 0, 1, 0) }); if cb then cb(val) end
	end
	if id then RegControl(id, defV, SetVal) end
	local function Upd(pos) local r = math.clamp((pos.X - trk.AbsolutePosition.X) / trk.AbsoluteSize.X, 0, 1); SetVal(minV + (maxV - minV) * r) end
	trk.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sl = true; Upd(i.Position) end end)
	UIS.InputChanged:Connect(function(i) if sl and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then Upd(i.Position) end end)
	UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sl = false end end)
end

local P1, P_Move, P2, P3 = Page(), Page(), Page(), Page()
local First = Tab("General", P1); Tab("Movement", P_Move); Tab("Visuals", P2); Tab("Settings", P3); First()

local ExecCard = N("Frame", { Size = UDim2.new(1, 0, 0, 148), BackgroundColor3 = C.Side }, P1, 9, C.Brd)
local ScriptBox = N("TextBox", { Size = UDim2.new(1, -16, 0, 82), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "-- Paste script here...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Code, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, MultiLine = true, ClearTextOnFocus = false, ClipsDescendants = true }, ExecCard, 7)
N("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, ScriptBox)
local StatusLbl = N("TextLabel", { Size = UDim2.new(1, -16, 0, 14), Position = UDim2.new(0, 10, 0, 94), BackgroundTransparency = 1, Text = "Ready", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, ExecCard)
local ExecBtn = N("TextButton", { Size = UDim2.new(0.68, -10, 0, 28), Position = UDim2.new(0, 8, 0, 112), BackgroundColor3 = C.Wht, Text = "EXECUTE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, ExecCard, 7)
local ClearBtn = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 28), Position = UDim2.new(0.68, 2, 0, 112), BackgroundColor3 = C.Btn, Text = "CLEAR", TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, ExecCard, 7)
ExecBtn.MouseEnter:Connect(function() Tw(ExecBtn, TI.H, { BackgroundColor3 = C.Acc }) end); ExecBtn.MouseLeave:Connect(function() Tw(ExecBtn, TI.H, { BackgroundColor3 = C.Wht }) end)
ClearBtn.MouseEnter:Connect(function() Tw(ClearBtn, TI.H, { BackgroundColor3 = C.Hov, TextColor3 = C.Txt }) end); ClearBtn.MouseLeave:Connect(function() Tw(ClearBtn, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)
ClearBtn.MouseButton1Click:Connect(function() ScriptBox.Text = ""; StatusLbl.Text = "Cleared"; StatusLbl.TextColor3 = C.Mut end)
ExecBtn.MouseButton1Click:Connect(function()
	if ScriptBox.Text == "" then return end
	local fn, err = loadstring(ScriptBox.Text)
	if not fn then StatusLbl.Text = "Syntax Error: " .. tostring(err); StatusLbl.TextColor3 = C.Dng; PlaySound(550209561, 0.4); return end
	local ok, rErr = pcall(fn)
	StatusLbl.Text = ok and "Executed successfully" or ("Runtime Error: " .. tostring(rErr)); StatusLbl.TextColor3 = ok and C.Suc or C.Dng
	if ok then PlaySound(4590657391, 0.45); Notify("Code Runner", "Executed successfully!", 2) else PlaySound(550209561, 0.4) end
end)

local function ApplyMovement(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = State["WalkSpeed"] or 16
		hum.UseJumpPower = true
		hum.JumpPower = State["JumpPower"] or 50
	end
end

Slider(P_Move, "WalkSpeed", "Walk Speed", 16, 200, 16, function(val)
	local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = val end
end, true)

local noAccelConn = nil
local function SetNoAccel(on)
	if on then
		if noAccelConn then return end
		noAccelConn = RunService.RenderStepped:Connect(function()
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not root or not hum then return end
			local dir = hum.MoveDirection
			local speed = State["WalkSpeed"] or 16
			if dir.Magnitude > 0 then
				root.AssemblyLinearVelocity = Vector3.new(dir.X * speed, root.AssemblyLinearVelocity.Y, dir.Z * speed)
			else
				root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
			end
		end)
	elseif noAccelConn then
		noAccelConn:Disconnect(); noAccelConn = nil
	end
end
Toggle(P_Move, "NoAccel", "Remove Acceleration", "Instant top speed and instant stop with zero momentum", SetNoAccel)
Slider(P_Move, "JumpPower", "Jump Power", 50, 100, 50, function(val)
	local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.UseJumpPower = true; hum.JumpPower = val end
end, true)

local noclipConn = nil
local minSafeY = -10
local function SetNoclip(on)
	if on then
		if noclipConn then return end
		noclipConn = RunService.Stepped:Connect(function()
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not char or not root then return end
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
			end
			if root.Position.Y < minSafeY then
				root.AssemblyLinearVelocity = Vector3.zero
				root.CFrame = CFrame.new(root.Position.X, 15, root.Position.Z)
			end
		end)
	else
		if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
		local char = LP.Character
		if char then
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") and (part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head") then
					part.CanCollide = true
				end
			end
		end
	end
end
Toggle(P_Move, "Noclip", "Noclip", "Walk through all obstacles with void fall protection", SetNoclip)

local charConn = LP.CharacterAdded:Connect(function(char)
	char:WaitForChild("Humanoid", 5)
	ApplyMovement(char)
end)

local fbOn, fbConn, sLight = false, nil, {}
local function SetFullbright(on)
	fbOn = on
	if on then
		sLight = { Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows, ExposureCompensation = Lighting.ExposureCompensation }
		fbConn = fbConn or RunService.RenderStepped:Connect(function() if fbOn then Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.Brightness, Lighting.ClockTime, Lighting.GlobalShadows, Lighting.ExposureCompensation = C.Wht, C.Wht, 2, 14, false, 0 end end)
	else
		if fbConn then fbConn:Disconnect(); fbConn = nil end; for k, v in pairs(sLight) do Lighting[k] = v end
	end
end
Toggle(P2, "Fullbright", "Fullbright", "Illuminates all dark areas and removes darkness", SetFullbright)

local EspDrop = Drop(P2, "ESP", "Player highlights, nametags, distance, boxes & tracers")
local espCache = {}
local function RemoveEspEntry(plr)
	local e = espCache[plr]
	if not e then return end
	if e.hl then e.hl:Destroy() end; if e.bb then e.bb:Destroy() end; if e.box then e.box:Destroy() end; if e.line then e.line:Destroy() end
	espCache[plr] = nil
end
local function ClearAllEsp() for plr in pairs(espCache) do RemoveEspEntry(plr) end end

local function UpdateEsp()
	local anyOn = State["EspHighlight"] or State["EspNames"] or State["EspDist"] or State["EspBox"] or State["EspTracers"]
	if not anyOn then ClearAllEsp(); return end
	local vpSize = Cam.ViewportSize
	local origin = Vector2.new(vpSize.X * 0.5, vpSize.Y)
	local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP then
			local char = plr.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local head = char and char:FindFirstChild("Head")
			local hum = char and char:FindFirstChildOfClass("Humanoid")

			if char and root and hum and hum.Health > 0 then
				local e = espCache[plr] or {}; espCache[plr] = e
				local col = (plr.TeamColor and plr.TeamColor.Color) or C.Acc

				if State["EspHighlight"] then
					if not e.hl or e.hl.Parent ~= char then
						if e.hl then e.hl:Destroy() end
						e.hl = N("Highlight", { Adornee = char, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillColor = col, OutlineColor = C.Wht, FillTransparency = 0.65, OutlineTransparency = 0 }, char)
					else e.hl.FillColor = col end
				elseif e.hl then e.hl:Destroy(); e.hl = nil end

				if (State["EspNames"] or State["EspDist"]) and head then
					if not e.bb or e.bb.Parent ~= head then
						if e.bb then e.bb:Destroy() end
						e.bb = N("BillboardGui", { Adornee = head, Size = UDim2.new(0, 180, 0, 28), StudsOffset = Vector3.new(0, 2.4, 0), AlwaysOnTop = true }, head)
						e.lbl = N("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextStrokeTransparency = 0.35 }, e.bb)
					end
					local parts = {}
					if State["EspNames"] then table.insert(parts, plr.DisplayName) end
					if State["EspDist"] and myRoot then table.insert(parts, "[" .. math.floor((myRoot.Position - root.Position).Magnitude) .. "m]") end
					e.lbl.Text = table.concat(parts, " "); e.lbl.TextColor3 = col; e.lbl.TextSize = State["EspTextSize"] or 13
				elseif e.bb then e.bb:Destroy(); e.bb = nil; e.lbl = nil end

				local screenPos, onScreen = Cam:WorldToViewportPoint(root.Position)
				local topPos = Cam:WorldToViewportPoint(root.Position + Vector3.new(0, 2.8, 0))
				local botPos = Cam:WorldToViewportPoint(root.Position - Vector3.new(0, 3.2, 0))

				if State["EspBox"] and onScreen then
					if not e.box then e.box = N("Frame", { BackgroundTransparency = 1, ZIndex = 2 }, OverlayLayer, nil, col) end
					local h = math.max(12, math.abs(botPos.Y - topPos.Y)); local w = h * 0.62
					e.box.Visible = true; e.box.Size = UDim2.new(0, w, 0, h); e.box.Position = UDim2.new(0, screenPos.X - w * 0.5, 0, topPos.Y)
					local st = e.box:FindFirstChildOfClass("UIStroke"); if st then st.Color = col end
				elseif e.box then e.box.Visible = false end

				if State["EspTracers"] and onScreen then
					if not e.line then e.line = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 2 }, OverlayLayer) end
					local target = Vector2.new(screenPos.X, botPos.Y); local diff = target - origin; local mid = (origin + target) * 0.5
					e.line.Visible = true; e.line.BackgroundColor3 = col; e.line.Size = UDim2.new(0, diff.Magnitude, 0, 1.5); e.line.Position = UDim2.new(0, mid.X, 0, mid.Y); e.line.Rotation = math.deg(math.atan2(diff.Y, diff.X))
				elseif e.line then e.line.Visible = false end
			else RemoveEspEntry(plr) end
		end
	end
end

Players.PlayerRemoving:Connect(RemoveEspEntry)
local espConn = RunService.RenderStepped:Connect(UpdateEsp)

Toggle(EspDrop, "EspHighlight", "Player Highlight", nil, UpdateEsp, true)
Toggle(EspDrop, "EspNames", "Nametags", nil, UpdateEsp, true)
Toggle(EspDrop, "EspDist", "Distance", nil, UpdateEsp, true)
Toggle(EspDrop, "EspBox", "Box ESP", nil, UpdateEsp, true)
Toggle(EspDrop, "EspTracers", "Tracer Lines", nil, UpdateEsp, true)
Slider(EspDrop, "EspTextSize", "Nametag Text Size", 10, 24, 13, UpdateEsp)
SectionLabel(P3, "Performance")

local FCard = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Side }, P3, 9, C.Brd)
N("TextLabel", { Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "Current Frame Rate", TextColor3 = C.Mut, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, FCard)
local FLbl = N("TextLabel", { Size = UDim2.new(0.4, -12, 1, 0), Position = UDim2.new(0.6, 0, 0, 0), BackgroundTransparency = 1, Text = "60 FPS", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right }, FCard)

local fpsOn, sFps = false, {}
local function SetFpsBoost(on)
	if on == fpsOn then return end; fpsOn = on
	if on then
		sFps = { GS = Lighting.GlobalShadows, FE = Lighting.FogEnd, FS = Lighting.FogStart, Q = settings().Rendering.QualityLevel, A = {}, F = {}, M = {}, R = {}, S = {}, P = {} }
		Lighting.GlobalShadows, Lighting.FogEnd, Lighting.FogStart = false, 9e9, 9e9; pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
		for _, c in ipairs(Lighting:GetDescendants()) do if c:IsA("Atmosphere") then sFps.A[c] = c.Density; c.Density = 0 elseif (c:IsA("BloomEffect") or c:IsA("BlurEffect") or c:IsA("DepthOfFieldEffect") or c:IsA("SunRaysEffect")) and c.Enabled then sFps.F[c] = true; c.Enabled = false end end
		for _, o in ipairs(workspace:GetDescendants()) do
			if o:IsA("BasePart") then
				if o.Material ~= Enum.Material.SmoothPlastic then sFps.M[o] = o.Material; o.Material = Enum.Material.SmoothPlastic end
				if o.Reflectance ~= 0 then sFps.R[o] = o.Reflectance; o.Reflectance = 0 end
				if o.CastShadow then sFps.S[o] = true; o.CastShadow = false end
			elseif (o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Fire") or o:IsA("Smoke") or o:IsA("Sparkles")) and o.Enabled then sFps.P[o] = true; o.Enabled = false end
		end
	else
		if not fbOn then Lighting.GlobalShadows = sFps.GS end; Lighting.FogEnd, Lighting.FogStart = sFps.FE, sFps.FS; pcall(function() settings().Rendering.QualityLevel = sFps.Q end)
		for k, v in pairs(sFps.A) do if k.Parent then k.Density = v end end; for k in pairs(sFps.F) do if k.Parent then k.Enabled = true end end; for k, v in pairs(sFps.M) do if k.Parent then k.Material = v end end; for k, v in pairs(sFps.R) do if k.Parent then k.Reflectance = v end end; for k in pairs(sFps.S) do if k.Parent then k.CastShadow = true end end; for k in pairs(sFps.P) do if k.Parent then k.Enabled = true end end
	end
end
Toggle(P3, "FpsBoost", "FPS Boost", "Smooth parts, removes particles, fog & shadows", SetFpsBoost)

SectionLabel(P3, "Config Manager")

local SaveData = { Configs = {}, AutoLoad = nil }
local FOLDER, FILE = "ModernPanelConfigs", "ModernPanelConfigs/saves.json"
local function PersistConfigs()
	pcall(function()
		if makefolder and isfolder and not isfolder(FOLDER) then makefolder(FOLDER) end
		if writefile then writefile(FILE, HttpService:JSONEncode(SaveData)) end
	end)
end
pcall(function()
	if isfile and readfile and isfile(FILE) then
		local dec = HttpService:JSONDecode(readfile(FILE))
		if type(dec) == "table" and type(dec.Configs) == "table" then SaveData = dec end
	end
end)

local function ApplyConfig(name)
	local cfg = SaveData.Configs[name]
	if not cfg then return false end
	for id, ctrl in pairs(Controls) do
		if cfg[id] ~= nil then ctrl.Set(cfg[id]) else ctrl.Set(ctrl.Default) end
	end
	return true
end

local SaveCard = N("Frame", { Size = UDim2.new(1, 0, 0, 76), BackgroundColor3 = C.Side }, P3, 9, C.Brd)
local CfgInput = N("TextBox", { Size = UDim2.new(0.68, -10, 0, 30), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "Config name...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, SaveCard, 7)
N("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, CfgInput)
local CreateCfgBtn = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 30), Position = UDim2.new(0.68, 2, 0, 8), BackgroundColor3 = C.Wht, Text = "CREATE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, SaveCard, 7)
CreateCfgBtn.MouseEnter:Connect(function() Tw(CreateCfgBtn, TI.H, { BackgroundColor3 = C.Acc }) end); CreateCfgBtn.MouseLeave:Connect(function() Tw(CreateCfgBtn, TI.H, { BackgroundColor3 = C.Wht }) end)

local AutoPill = N("Frame", { Size = UDim2.new(1, -16, 0, 24), Position = UDim2.new(0, 8, 0, 44), BackgroundColor3 = C.Btn }, SaveCard, 6)
local AutoStatus = N("TextLabel", { Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1, Text = SaveData.AutoLoad and ("Auto-Load Active: " .. SaveData.AutoLoad) or "Auto-Load: None", TextColor3 = SaveData.AutoLoad and C.Acc or C.Mut, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, AutoPill)

local LoadList, ResizeLoadDrop, LoadSubLbl = Drop(P3, "Saved Profiles", "Empty • Save a profile above to see it here")

local function RefreshConfigList()
	for _, child in ipairs(LoadList:GetChildren()) do if child:IsA("Frame") or child:IsA("TextLabel") then child:Destroy() end end
	local names = {}
	for k in pairs(SaveData.Configs) do table.insert(names, k) end
	table.sort(names)

	AutoStatus.Text = SaveData.AutoLoad and ("Auto-Load Active: " .. SaveData.AutoLoad) or "Auto-Load: None"
	AutoStatus.TextColor3 = SaveData.AutoLoad and C.Acc or C.Mut
	LoadSubLbl.Text = #names > 0 and (#names .. " saved profile(s) • Click to manage") or "Empty • Save a profile above to see it here"

	if #names == 0 then
		N("TextLabel", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "No saved profiles yet.", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11 }, LoadList)
	else
		for _, name in ipairs(names) do
			local isAuto = (SaveData.AutoLoad == name)
			local row = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn }, LoadList, 7)
			if isAuto then N("UIStroke", { Color = C.Acc, Thickness = 1 }, row) end

			N("TextLabel", { Size = UDim2.new(1, -142, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = (isAuto and "★ " or "") .. name, TextColor3 = isAuto and C.Acc or C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, row)

			local loadB = N("TextButton", { Size = UDim2.new(0, 44, 0, 24), Position = UDim2.new(1, -134, 0.5, -12), BackgroundColor3 = C.Side, Text = "Load", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 6)
			local autoB = N("TextButton", { Size = UDim2.new(0, 52, 0, 24), Position = UDim2.new(1, -86, 0.5, -12), BackgroundColor3 = isAuto and C.Wht or C.Side, Text = isAuto and "Auto ✓" or "Auto", TextColor3 = isAuto and C.Drk or C.Mut, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 6)
			local delB = N("TextButton", { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -30, 0.5, -12), BackgroundColor3 = C.Side, Text = "×", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false }, row, 6)

			loadB.MouseEnter:Connect(function() Tw(loadB, TI.H, { BackgroundColor3 = C.Acc, TextColor3 = C.Drk }) end)
			loadB.MouseLeave:Connect(function() Tw(loadB, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Txt }) end)
			delB.MouseEnter:Connect(function() Tw(delB, TI.H, { BackgroundColor3 = C.Dng, TextColor3 = C.Wht }) end)
			delB.MouseLeave:Connect(function() Tw(delB, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Dng }) end)

			loadB.MouseButton1Click:Connect(function() ApplyConfig(name); AutoStatus.Text = "Loaded profile: " .. name; AutoStatus.TextColor3 = C.Suc; Notify("Config Loaded", name, 2) end)
			autoB.MouseButton1Click:Connect(function() SaveData.AutoLoad = (SaveData.AutoLoad == name) and nil or name; PersistConfigs(); RefreshConfigList() end)
			delB.MouseButton1Click:Connect(function() SaveData.Configs[name] = nil; if SaveData.AutoLoad == name then SaveData.AutoLoad = nil end; PersistConfigs(); RefreshConfigList() end)
		end
	end
	ResizeLoadDrop()
end

CreateCfgBtn.MouseButton1Click:Connect(function()
	local name = CfgInput.Text:match("^%s*(.-)%s*$")
	if name == "" then AutoStatus.Text = "Please enter a profile name first"; AutoStatus.TextColor3 = C.Dng; return end
	local snap = {}; for k, v in pairs(State) do snap[k] = v end
	SaveData.Configs[name] = snap; PersistConfigs(); CfgInput.Text = ""
	RefreshConfigList()
	AutoStatus.Text = "Saved profile: " .. name; AutoStatus.TextColor3 = C.Suc
	Notify("Config Saved", name, 2)
end)
RefreshConfigList()

SectionLabel(P3, "Actions")

local ResetRow = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1 }, P3)
local ResetPlrBtn = N("TextButton", { Size = UDim2.new(0.5, -4, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = C.Btn, Text = "Reset Player", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, ResetRow, 8, C.Acc)
local ResetAllBtn = N("TextButton", { Size = UDim2.new(0.5, -4, 1, 0), Position = UDim2.new(0.5, 4, 0, 0), BackgroundColor3 = C.Btn, Text = "Reset All", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, ResetRow, 8, C.Brd)

ResetPlrBtn.MouseEnter:Connect(function() Tw(ResetPlrBtn, TI.H, { BackgroundColor3 = C.Acc, TextColor3 = C.Drk }) end); ResetPlrBtn.MouseLeave:Connect(function() Tw(ResetPlrBtn, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Acc }) end)
ResetAllBtn.MouseEnter:Connect(function() Tw(ResetAllBtn, TI.H, { BackgroundColor3 = C.Hov }) end); ResetAllBtn.MouseLeave:Connect(function() Tw(ResetAllBtn, TI.H, { BackgroundColor3 = C.Btn }) end)

ResetPlrBtn.MouseButton1Click:Connect(function()
SaveData.Configs[SaveData.AutoLoad] then ApplyConfig(SaveData.AutoLoad); autoLoadedName = SaveData.AutoLoad end
Enter()
task.delay(0.35, function() PlaySound(4590657391, 0.5); Notify("Modern Panel", autoLoadedName and ("Loaded successfully! (Auto: " .. autoLoadedName .. ")") or "Loaded successfully!", 3) end)
