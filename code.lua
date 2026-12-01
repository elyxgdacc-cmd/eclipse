local Players, Lighting, RunService, TweenService, UIS, HttpService, StarterGui, SoundService = game:GetService("Players"), game:GetService("Lighting"), game:GetService("RunService"), game:GetService("TweenService"), game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("StarterGui"), game:GetService("SoundService")
local LP, Cam = Players.LocalPlayer, workspace.CurrentCamera
local PG = LP:WaitForChild("PlayerGui")
if PG:FindFirstChild("ModernPanelUI") then PG.ModernPanelUI:Destroy() end

local App = {
	Anim = false,
	Pos = UDim2.new(0.5, 0, 0.5, 0),
	State = {},
	Controls = {},
	Tabs = {},
	Conns = {},
	ExtraCleanup = {},
	EspCache = {},
	SavedFps = {},
	SavedLight = {},
	FbOn = false,
	FpsOn = false,
	SaveData = { Configs = {}, AutoLoad = nil },
}

local function Notify(title, text, dur)
	pcall(function() StarterGui:SetCore("SendNotification", { Title = title, Text = text, Duration = dur or 3 }) end)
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

local Gui = N("ScreenGui", { Name = "ModernPanelUI", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, PG)
local OverlayLayer = N("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1 }, Gui)
local Pill = N("TextButton", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.06, 0, 0.14, 0), Size = UDim2.new(0, 86, 0, 34), BackgroundColor3 = C.Side, Text = "OPEN", TextColor3 = C.Acc, TextSize = 12, Font = Enum.Font.GothamBold, AutoButtonColor = false, Visible = false, ZIndex = 10 }, Gui, UDim.new(1, 0), C.Acc)
local PScale = N("UIScale", { Scale = 0 }, Pill)
local Main = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = App.Pos, Size = UDim2.new(0, 440, 0, 300), BackgroundColor3 = C.Main, ClipsDescendants = true, Active = true, ZIndex = 5 }, Gui, 14)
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
local function RegControl(id, def, set) App.State[id] = def; App.Controls[id] = { Default = def, Set = set } end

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
	table.insert(App.Tabs, { B = b, I = ind, P = p })
	local function Sel()
		for _, t in ipairs(App.Tabs) do t.P.Visible = false; Tw(t.B, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Mut }); Tw(t.I, TI.H, { BackgroundTransparency = 1, Size = UDim2.new(0, 3, 0, 0) }) end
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
		v = v and true or false; if on == v then return end; on = v; App.State[id] = on; g.Text = on and "ON" or "OFF"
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
		val = math.clamp(math.floor(v + 0.5), minV, maxV); App.State[id] = val; vL.Text = tostring(val)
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

do
	local card = N("Frame", { Size = UDim2.new(1, 0, 0, 148), BackgroundColor3 = C.Side }, P1, 9, C.Brd)
	local box = N("TextBox", { Size = UDim2.new(1, -16, 0, 82), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "-- Paste script here...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Code, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, MultiLine = true, ClearTextOnFocus = false, ClipsDescendants = true }, card, 7)
	N("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, box)
	local st = N("TextLabel", { Size = UDim2.new(1, -16, 0, 14), Position = UDim2.new(0, 10, 0, 94), BackgroundTransparency = 1, Text = "Ready", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, card)
	local runB = N("TextButton", { Size = UDim2.new(0.68, -10, 0, 28), Position = UDim2.new(0, 8, 0, 112), BackgroundColor3 = C.Wht, Text = "EXECUTE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, card, 7)
	local clrB = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 28), Position = UDim2.new(0.68, 2, 0, 112), BackgroundColor3 = C.Btn, Text = "CLEAR", TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, card, 7)
	runB.MouseEnter:Connect(function() Tw(runB, TI.H, { BackgroundColor3 = C.Acc }) end); runB.MouseLeave:Connect(function() Tw(runB, TI.H, { BackgroundColor3 = C.Wht }) end)
	clrB.MouseEnter:Connect(function() Tw(clrB, TI.H, { BackgroundColor3 = C.Hov, TextColor3 = C.Txt }) end); clrB.MouseLeave:Connect(function() Tw(clrB, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)
	clrB.MouseButton1Click:Connect(function() box.Text = ""; st.Text = "Cleared"; st.TextColor3 = C.Mut end)
	runB.MouseButton1Click:Connect(function()
		if box.Text == "" then return end
		local fn, err = loadstring(box.Text)
		if not fn then st.Text = "Syntax Error: " .. tostring(err); st.TextColor3 = C.Dng; PlaySound(550209561, 0.4); return end
		local ok, rErr = pcall(fn)
		st.Text = ok and "Executed successfully" or ("Runtime Error: " .. tostring(rErr)); st.TextColor3 = ok and C.Suc or C.Dng
		if ok then PlaySound(4590657391, 0.45); Notify("Code Runner", "Executed successfully!", 2) else PlaySound(550209561, 0.4) end
	end)
end

Slider(P_Move, "WalkSpeed", "Walk Speed", 16, 200, 16, function(val)
	local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = val end
end, true)

Toggle(P_Move, "NoAccel", "Remove Acceleration", "Instant top speed and instant stop with zero momentum", function(on)
	if on then
		if App.Conns.NoAccel then return end
		App.Conns.NoAccel = RunService.RenderStepped:Connect(function()
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not root or not hum then return end
			local dir, spd = hum.MoveDirection, App.State["WalkSpeed"] or 16
			root.AssemblyLinearVelocity = dir.Magnitude > 0 and Vector3.new(dir.X * spd, root.AssemblyLinearVelocity.Y, dir.Z * spd) or Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
		end)
	elseif App.Conns.NoAccel then
		App.Conns.NoAccel:Disconnect(); App.Conns.NoAccel = nil
	end
end)

Slider(P_Move, "JumpPower", "Jump Power", 50, 100, 50, function(val)
	local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.UseJumpPower = true; hum.JumpPower = val end
end, true)

local function SetNoclip(on)
	if on then
		if App.Conns.Noclip then return end
		App.Conns.Noclip = RunService.Stepped:Connect(function()
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not char or not root then return end
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
			end
			if root.Position.Y < -10 then
				root.AssemblyLinearVelocity = Vector3.zero
				root.CFrame = CFrame.new(root.Position.X, 15, root.Position.Z)
			end
		end)
	else
		if App.Conns.Noclip then App.Conns.Noclip:Disconnect(); App.Conns.Noclip = nil end
		local char = LP.Character
		if char then
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") and (part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head") then part.CanCollide = true end
			end
		end
	end
end
Toggle(P_Move, "Noclip", "Noclip", "Walk through all obstacles with void fall protection", SetNoclip)

App.Conns.Char = LP.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid", 5)
	if hum then hum.WalkSpeed = App.State["WalkSpeed"] or 16; hum.UseJumpPower = true; hum.JumpPower = App.State["JumpPower"] or 50 end
end)
local function SetFullbright(on)
	App.FbOn = on
	if on then
		App.SavedLight = { Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows, ExposureCompensation = Lighting.ExposureCompensation }
		App.Conns.Fb = App.Conns.Fb or RunService.RenderStepped:Connect(function() if App.FbOn then Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.Brightness, Lighting.ClockTime, Lighting.GlobalShadows, Lighting.ExposureCompensation = C.Wht, C.Wht, 2, 14, false, 0 end end)
	else
		if App.Conns.Fb then App.Conns.Fb:Disconnect(); App.Conns.Fb = nil end
		for k, v in pairs(App.SavedLight) do Lighting[k] = v end
	end
end
Toggle(P2, "Fullbright", "Fullbright", "Illuminates all dark areas and removes darkness", SetFullbright)

local function RemoveEspEntry(plr)
	local e = App.EspCache[plr]
	if not e then return end
	if e.hl then e.hl:Destroy() end; if e.bb then e.bb:Destroy() end; if e.box then e.box:Destroy() end; if e.line then e.line:Destroy() end
	App.EspCache[plr] = nil
end
local function ClearAllEsp() for plr in pairs(App.EspCache) do RemoveEspEntry(plr) end end

local function UpdateEsp()
	local S = App.State
	if not (S["EspHighlight"] or S["EspNames"] or S["EspDist"] or S["EspBox"] or S["EspTracers"]) then ClearAllEsp(); return end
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
				local e = App.EspCache[plr] or {}; App.EspCache[plr] = e
				local col = (plr.TeamColor and plr.TeamColor.Color) or C.Acc

				if S["EspHighlight"] then
					if not e.hl or e.hl.Parent ~= char then
						if e.hl then e.hl:Destroy() end
						e.hl = N("Highlight", { Adornee = char, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillColor = col, OutlineColor = C.Wht, FillTransparency = 0.65, OutlineTransparency = 0 }, char)
					else e.hl.FillColor = col end
				elseif e.hl then e.hl:Destroy(); e.hl = nil end

				if (S["EspNames"] or S["EspDist"]) and head then
					if not e.bb or e.bb.Parent ~= head then
						if e.bb then e.bb:Destroy() end
						e.bb = N("BillboardGui", { Adornee = head, Size = UDim2.new(0, 180, 0, 28), StudsOffset = Vector3.new(0, 2.4, 0), AlwaysOnTop = true }, head)
						e.lbl = N("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextStrokeTransparency = 0.35 }, e.bb)
					end
					local parts = {}
					if S["EspNames"] then table.insert(parts, plr.DisplayName) end
					if S["EspDist"] and myRoot then table.insert(parts, "[" .. math.floor((myRoot.Position - root.Position).Magnitude) .. "m]") end
					e.lbl.Text = table.concat(parts, " "); e.lbl.TextColor3 = col; e.lbl.TextSize = S["EspTextSize"] or 13
				elseif e.bb then e.bb:Destroy(); e.bb = nil; e.lbl = nil end

				local screenPos, onScreen = Cam:WorldToViewportPoint(root.Position)
				local topPos = Cam:WorldToViewportPoint(root.Position + Vector3.new(0, 2.8, 0))
				local botPos = Cam:WorldToViewportPoint(root.Position - Vector3.new(0, 3.2, 0))

				if S["EspBox"] and onScreen then
					if not e.box then e.box = N("Frame", { BackgroundTransparency = 1, ZIndex = 2 }, OverlayLayer, nil, col) end
					local h = math.max(12, math.abs(botPos.Y - topPos.Y)); local w = h * 0.62
					e.box.Visible = true; e.box.Size = UDim2.new(0, w, 0, h); e.box.Position = UDim2.new(0, screenPos.X - w * 0.5, 0, topPos.Y)
					local st = e.box:FindFirstChildOfClass("UIStroke"); if st then st.Color = col end
				elseif e.box then e.box.Visible = false end

				if S["EspTracers"] and onScreen then
					if not e.line then e.line = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 2 }, OverlayLayer) end
					local target = Vector2.new(screenPos.X, botPos.Y); local diff = target - origin; local mid = (origin + target) * 0.5
					e.line.Visible = true; e.line.BackgroundColor3 = col; e.line.Size = UDim2.new(0, diff.Magnitude, 0, 1.5); e.line.Position = UDim2.new(0, mid.X, 0, mid.Y); e.line.Rotation = math.deg(math.atan2(diff.Y, diff.X))
				elseif e.line then e.line.Visible = false end
			else RemoveEspEntry(plr) end
		end
	end
end

App.Conns.PlrRem = Players.PlayerRemoving:Connect(RemoveEspEntry)
App.Conns.Esp = RunService.RenderStepped:Connect(UpdateEsp)

do
	local EspDrop = Drop(P2, "ESP", "Player highlights, nametags, distance, boxes & tracers")
	Toggle(EspDrop, "EspHighlight", "Player Highlight", nil, UpdateEsp, true)
	Toggle(EspDrop, "EspNames", "Nametags", nil, UpdateEsp, true)
	Toggle(EspDrop, "EspDist", "Distance", nil, UpdateEsp, true)
	Toggle(EspDrop, "EspBox", "Box ESP", nil, UpdateEsp, true)
	Toggle(EspDrop, "EspTracers", "Tracer Lines", nil, UpdateEsp, true)
	Slider(EspDrop, "EspTextSize", "Nametag Text Size", 10, 24, 13, UpdateEsp)
end
SectionLabel(P3, "Performance")
local FLbl
do
	local fCard = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Side }, P3, 9, C.Brd)
	N("TextLabel", { Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "Current Frame Rate", TextColor3 = C.Mut, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, fCard)
	FLbl = N("TextLabel", { Size = UDim2.new(0.4, -12, 1, 0), Position = UDim2.new(0.6, 0, 0, 0), BackgroundTransparency = 1, Text = "60 FPS", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right }, fCard)
end

local function SetFpsBoost(on)
	if on == App.FpsOn then return end; App.FpsOn = on
	local s = App.SavedFps
	if on then
		App.SavedFps = { GS = Lighting.GlobalShadows, FE = Lighting.FogEnd, FS = Lighting.FogStart, Q = settings().Rendering.QualityLevel, A = {}, F = {}, M = {}, R = {}, S = {}, P = {} }; s = App.SavedFps
		Lighting.GlobalShadows, Lighting.FogEnd, Lighting.FogStart = false, 9e9, 9e9; pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
		for _, c in ipairs(Lighting:GetDescendants()) do if c:IsA("Atmosphere") then s.A[c] = c.Density; c.Density = 0 elseif (c:IsA("BloomEffect") or c:IsA("BlurEffect") or c:IsA("DepthOfFieldEffect") or c:IsA("SunRaysEffect")) and c.Enabled then s.F[c] = true; c.Enabled = false end end
		for _, o in ipairs(workspace:GetDescendants()) do
			if o:IsA("BasePart") then
				if o.Material ~= Enum.Material.SmoothPlastic then s.M[o] = o.Material; o.Material = Enum.Material.SmoothPlastic end
				if o.Reflectance ~= 0 then s.R[o] = o.Reflectance; o.Reflectance = 0 end
				if o.CastShadow then s.S[o] = true; o.CastShadow = false end
			elseif (o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Fire") or o:IsA("Smoke") or o:IsA("Sparkles")) and o.Enabled then s.P[o] = true; o.Enabled = false end
		end
	else
		if not App.FbOn then Lighting.GlobalShadows = s.GS end; Lighting.FogEnd, Lighting.FogStart = s.FE, s.FS; pcall(function() settings().Rendering.QualityLevel = s.Q end)
		for k, v in pairs(s.A or {}) do if k.Parent then k.Density = v end end; for k in pairs(s.F or {}) do if k.Parent then k.Enabled = true end end; for k, v in pairs(s.M or {}) do if k.Parent then k.Material = v end end; for k, v in pairs(s.R or {}) do if k.Parent then k.Reflectance = v end end; for k in pairs(s.S or {}) do if k.Parent then k.CastShadow = true end end; for k in pairs(s.P or {}) do if k.Parent then k.Enabled = true end end
	end
end
Toggle(P3, "FpsBoost", "FPS Boost", "Smooth parts, removes particles, fog & shadows", SetFpsBoost)

SectionLabel(P3, "Config Manager")
local function PersistConfigs()
	pcall(function()
		if makefolder and isfolder and not isfolder("ModernPanelConfigs") then makefolder("ModernPanelConfigs") end
		if writefile then writefile("ModernPanelConfigs/saves.json", HttpService:JSONEncode(App.SaveData)) end
	end)
end
pcall(function()
	if isfile and readfile and isfile("ModernPanelConfigs/saves.json") then
		local dec = HttpService:JSONDecode(readfile("ModernPanelConfigs/saves.json"))
		if type(dec) == "table" and type(dec.Configs) == "table" then App.SaveData = dec end
	end
end)
local function ApplyConfig(name)
	local cfg = App.SaveData.Configs[name]
	if not cfg then return false end
	for id, ctrl in pairs(App.Controls) do if cfg[id] ~= nil then ctrl.Set(cfg[id]) else ctrl.Set(ctrl.Default) end end
	return true
end

local AutoStatus
do
	local sCard = N("Frame", { Size = UDim2.new(1, 0, 0, 76), BackgroundColor3 = C.Side }, P3, 9, C.Brd)
	local cfgIn = N("TextBox", { Size = UDim2.new(0.68, -10, 0, 30), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "Config name...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, sCard, 7)
	N("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, cfgIn)
	local createB = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 30), Position = UDim2.new(0.68, 2, 0, 8), BackgroundColor3 = C.Wht, Text = "CREATE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, sCard, 7)
	createB.MouseEnter:Connect(function() Tw(createB, TI.H, { BackgroundColor3 = C.Acc }) end); createB.MouseLeave:Connect(function() Tw(createB, TI.H, { BackgroundColor3 = C.Wht }) end)
	local aPill = N("Frame", { Size = UDim2.new(1, -16, 0, 24), Position = UDim2.new(0, 8, 0, 44), BackgroundColor3 = C.Btn }, sCard, 6)
	AutoStatus = N("TextLabel", { Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1, Text = App.SaveData.AutoLoad and ("Auto-Load Active: " .. App.SaveData.AutoLoad) or "Auto-Load: None", TextColor3 = App.SaveData.AutoLoad and C.Acc or C.Mut, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, aPill)

	local LoadList, ResizeLoadDrop, LoadSubLbl = Drop(P3, "Saved Profiles", "Empty • Save a profile above to see it here")
	local function RefreshConfigList()
		for _, ch in ipairs(LoadList:GetChildren()) do if ch:IsA("Frame") or ch:IsA("TextLabel") then ch:Destroy() end end
		local names = {}; for k in pairs(App.SaveData.Configs) do table.insert(names, k) end; table.sort(names)
		AutoStatus.Text = App.SaveData.AutoLoad and ("Auto-Load Active: " .. App.SaveData.AutoLoad) or "Auto-Load: None"
		AutoStatus.TextColor3 = App.SaveData.AutoLoad and C.Acc or C.Mut
		LoadSubLbl.Text = #names > 0 and (#names .. " saved profile(s) • Click to manage") or "Empty • Save a profile above to see it here"
		if #names == 0 then
			N("TextLabel", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "No saved profiles yet.", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11 }, LoadList)
		else
			for _, name in ipairs(names) do
				local isAuto = (App.SaveData.AutoLoad == name)
				local row = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn }, LoadList, 7)
				if isAuto then N("UIStroke", { Color = C.Acc, Thickness = 1 }, row) end
				N("TextLabel", { Size = UDim2.new(1, -142, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = (isAuto and "★ " or "") .. name, TextColor3 = isAuto and C.Acc or C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, row)
				local loadB = N("TextButton", { Size = UDim2.new(0, 44, 0, 24), Position = UDim2.new(1, -134, 0.5, -12), BackgroundColor3 = C.Side, Text = "Load", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 6)
				local autoB = N("TextButton", { Size = UDim2.new(0, 52, 0, 24), Position = UDim2.new(1, -86, 0.5, -12), BackgroundColor3 = isAuto and C.Wht or C.Side, Text = isAuto and "Auto ✓" or "Auto", TextColor3 = isAuto and C.Drk or C.Mut, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 6)
				local delB = N("TextButton", { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -30, 0.5, -12), BackgroundColor3 = C.Side, Text = "×", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false }, row, 6)
				loadB.MouseEnter:Connect(function() Tw(loadB, TI.H, { BackgroundColor3 = C.Acc, TextColor3 = C.Drk }) end); loadB.MouseLeave:Connect(function() Tw(loadB, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Txt }) end)
				delB.MouseEnter:Connect(function() Tw(delB, TI.H, { BackgroundColor3 = C.Dng, TextColor3 = C.Wht }) end); delB.MouseLeave:Connect(function() Tw(delB, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Dng }) end)
				loadB.MouseButton1Click:Connect(function() ApplyConfig(name); AutoStatus.Text = "Loaded profile: " .. name; AutoStatus.TextColor3 = C.Suc; Notify("Config Loaded", name, 2) end)
				autoB.MouseButton1Click:Connect(function() App.SaveData.AutoLoad = (App.SaveData.AutoLoad == name) and nil or name; PersistConfigs(); RefreshConfigList() end)
				delB.MouseButton1Click:Connect(function() App.SaveData.Configs[name] = nil; if App.SaveData.AutoLoad == name then App.SaveData.AutoLoad = nil end; PersistConfigs(); RefreshConfigList() end)
			end
		end
		ResizeLoadDrop()
	end
	createB.MouseButton1Click:Connect(function()
		local name = cfgIn.Text:match("^%s*(.-)%s*$")
		if name == "" then AutoStatus.Text = "Please enter a profile name first"; AutoStatus.TextColor3 = C.Dng; return end
		local snap = {}; for k, v in pairs(App.State) do snap[k] = v end
		App.SaveData.Configs[name] = snap; PersistConfigs(); cfgIn.Text = ""; RefreshConfigList()
		AutoStatus.Text = "Saved profile: " .. name; AutoStatus.TextColor3 = C.Suc; Notify("Config Saved", name, 2)
	end)
	RefreshConfigList()
end

SectionLabel(P3, "Actions")
local UnloadBtn
do
	local rRow = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1 }, P3)
	local rPlr = N("TextButton", { Size = UDim2.new(0.5, -4, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = C.Btn, Text = "Reset Player", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, rRow, 8, C.Acc)
	local rAll = N("TextButton", { Size = UDim2.new(0.5, -4, 1, 0), Position = UDim2.new(0.5, 4, 0, 0), BackgroundColor3 = C.Btn, Text = "Reset All", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, rRow, 8, C.Brd)
	rPlr.MouseEnter:Connect(function() Tw(rPlr, TI.H, { BackgroundColor3 = C.Acc, TextColor3 = C.Drk }) end); rPlr.MouseLeave:Connect(function() Tw(rPlr, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Acc }) end)
	rAll.MouseEnter:Connect(function() Tw(rAll, TI.H, { BackgroundColor3 = C.Hov }) end); rAll.MouseLeave:Connect(function() Tw(rAll, TI.H, { BackgroundColor3 = C.Btn }) end)
rPlr.MouseButton1Click:Connect(function() local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.Health = 0 else LP:LoadCharacter() end end)
rAll.MouseButton1Click:Connect(function() for _, ctrl in pairs(App.Controls) do ctrl.Set(ctrl.Default) end; ClearAllEsp(); AutoStatus.Text = "All settings reset to default"; AutoStatus.TextColor3 = C.Mut end)
UnloadBtn = N("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn, Text = "Unload UI", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, P3, 8, C.Dng)
UnloadBtn.MouseEnter:Connect(function() Tw(UnloadBtn, TI.H, { BackgroundColor3 = C.Dng, TextColor3 = C.Wht }) end); UnloadBtn.MouseLeave:Connect(function() Tw(UnloadBtn, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Dng }) end)
end
do
local fc, lt = 0, os.clock()
App.Conns.Fps = RunService.RenderStepped:Connect(function() fc += 1; local now = os.clock(); if now - lt >= 0.5 then local fps = math.floor(fc / (now - lt) + 0.5); FLbl.Text = fps .. " FPS"; FLbl.TextColor3 = fps >= 50 and C.Suc or (fps >= 30 and C.Acc or C.Dng); fc, lt = 0, now end end)
end
local function Enter()
App.Anim, Pill.Visible, Main.Visible = true, false, true
Main.Position = UDim2.new(App.Pos.X.Scale, App.Pos.X.Offset, App.Pos.Y.Scale, App.Pos.Y.Offset + 18)
MScale.Scale, Main.BackgroundTransparency, MStroke.Transparency = 0.85, 0.35, 0.5
Tw(Main, TI.E, { Position = App.Pos, BackgroundTransparency = 0 }); Tw(MStroke, TI.E, { Transparency = 0 })
local s = Tw(MScale, TI.S, { Scale = 1 })
for i, t in ipairs(App.Tabs) do t.B.Position, t.B.TextTransparency, t.B.BackgroundTransparency = UDim2.new(0, -14, 0, 0), 1, 1; task.delay((i - 1) * 0.045, function() if t.B.Parent then Tw(t.B, TI.G, { Position = UDim2.new(), TextTransparency = 0, BackgroundTransparency = 0 }) end end) end
s.Completed:Connect(function() App.Anim = false end)
end
local function Unload()
if App.Anim then return end; App.Anim = true
for _, c in pairs(App.Conns) do c:Disconnect() end
for _, fn in ipairs(App.ExtraCleanup) do pcall(fn) end
if App.FbOn then SetFullbright(false) end; if App.FpsOn then SetFpsBoost(false) end
SetNoclip(false); ClearAllEsp()
for _, ctrl in pairs(App.Controls) do ctrl.Set(ctrl.Default) end
Tw(Main, TI.X, { Position = UDim2.new(Main.Position.X.Scale, Main.Position.X.Offset, Main.Position.Y.Scale, Main.Position.Y.Offset + 22), BackgroundTransparency = 1 }); Tw(MStroke, TI.X, { Transparency = 1 })
Tw(MScale, TI.X, { Scale = 0.78 }).Completed:Connect(function() Gui:Destroy() end)
end
MinBtn.MouseButton1Click:Connect(function()
if App.Anim then return end; App.Anim, App.Pos = true, Main.Position
Tw(Main, TI.X, { Position = UDim2.new(App.Pos.X.Scale, App.Pos.X.Offset, App.Pos.Y.Scale, App.Pos.Y.Offset + 14), BackgroundTransparency = 0.6 }); Tw(MStroke, TI.X, { Transparency = 1 })
Tw(MScale, TI.X, { Scale = 0.82 }).Completed:Connect(function()
Main.Visible, Main.Position, Pill.Visible = false, App.Pos, true
PScale.Scale, Pill.BackgroundTransparency, Pill.TextTransparency = 0.5, 0.4, 0.4
Tw(Pill, TI.E, { BackgroundTransparency = 0, TextTransparency = 0 }); Tw(PScale, TI.S, { Scale = 1 }).Completed:Connect(function() App.Anim = false end)
end)
end)
Pill.MouseButton1Click:Connect(function() if App.Anim then return end; App.Anim = true; Tw(Pill, TI.X, { BackgroundTransparency = 1, TextTransparency = 1 }); Tw(PScale, TI.X, { Scale = 0.4 }).Completed:Connect(Enter) end)
CloseBtn.MouseButton1Click:Connect(Unload); UnloadBtn.MouseButton1Click:Connect(Unload)
local function Drag(o, isM)
local d, st, ps
o.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d, st, ps = true, i.Position, o.Position; i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then d = false; if isM then App.Pos = o.Position end end end) end end)
UIS.InputChanged:Connect(function(i) if d and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local dl = i.Position - st; o.Position = UDim2.new(ps.X.Scale, ps.X.Offset + dl.X, ps.Y.Scale, ps.Y.Offset + dl.Y); if isM then App.Pos = o.Position end end end)
end
Drag(Main, true); Drag(Pill, false)
local Panel = {
Pages = { General = P1, Movement = P_Move, Visuals = P2, Settings = P3 },
Colors = C, State = App.State, New = N, Tween = Tw, Notify = Notify, Sound = PlaySound,
AddSection = SectionLabel, AddToggle = Toggle, AddDropdown = Drop, AddSlider = Slider,
AddTab = function(name)
local p = Page(); Tab(name, p); p.Visible = false
local last = App.Tabs[#App.Tabs]
if last and last.B then last.B.Position = UDim2.new(); last.B.TextTransparency = 0; last.B.BackgroundTransparency = 0 end
if App.SaveData.AutoLoad and App.SaveData.Configs[App.SaveData.AutoLoad] then ApplyConfig(App.SaveData.AutoLoad) end
return p
end,
OnUnload = function(fn) table.insert(App.ExtraCleanup, fn) end
}
local autoLoaded = App.SaveData.AutoLoad and ApplyConfig(App.SaveData.AutoLoad) and App.SaveData.AutoLoad or nil
Enter()
task.delay(0.35, function() PlaySound(4590657391, 0.5); Notify("Modern Panel", autoLoaded and ("Loaded successfully! (Auto: " .. autoLoaded .. ")") or "Loaded successfully!", 3) end)

-- =============================================================================
-- PRO HACKER MODULE: INFINITE JUMP, MOBILE/PC SHIFTLOCK FLY & TP FORWARD
-- =============================================================================
do
	local P_Pro = Panel.AddTab("Pro")
	local proConns = {}

	-- 1. Infinite Jump
	Panel.AddToggle(P_Pro, "InfJump", "Infinite Jump", "Jump repeatedly in mid-air without touching the ground", function(on)
		if on then
			if proConns.InfJump then return end
			proConns.InfJump = UIS.JumpRequest:Connect(function()
				local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
				if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
			end)
		elseif proConns.InfJump then
			proConns.InfJump:Disconnect(); proConns.InfJump = nil
		end
	end)

	-- 2. Mobile & PC Camera-Locked 3D Fly
	local flyBV, flyBG
	local function StopFly()
		if proConns.Fly then proConns.Fly:Disconnect(); proConns.Fly = nil end
		if flyBV then flyBV:Destroy(); flyBV = nil end
		if flyBG then flyBG:Destroy(); flyBG = nil end
		UIS.MouseBehavior = Enum.MouseBehavior.Default
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.PlatformStand = false
			hum.AutoRotate = true
			hum.CameraOffset = Vector3.zero
		end
	end

	Panel.AddToggle(P_Pro, "Fly", "Fly", "Camera-locked 3D flight (works with mobile thumbstick & WASD)", function(on)
		if on then
			if proConns.Fly then return end
			proConns.Fly = RunService.RenderStepped:Connect(function()
				local char = LP.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if not root or not hum then return end

				if not flyBV or flyBV.Parent ~= root then
					if flyBV then flyBV:Destroy() end
					flyBV = Instance.new("BodyVelocity")
					flyBV.MaxForce = Vector3.new(1e6, 1e6, 1e6)
					flyBV.Parent = root
				end
				if not flyBG or flyBG.Parent ~= root then
					if flyBG then flyBG:Destroy() end
					flyBG = Instance.new("BodyGyro")
					flyBG.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
					flyBG.P = 9e4
					flyBG.Parent = root
				end

				-- Shift-Lock behavior for PC & Mobile
				hum.PlatformStand = true
				hum.AutoRotate = false
				hum.CameraOffset = Vector3.new(1.75, 0, 0)
				if UIS.MouseEnabled and not UIS.TouchEnabled then
					UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
				end

				local cf = Cam.CFrame
				local flatLook = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
				flatLook = flatLook.Magnitude > 0.001 and flatLook.Unit or Vector3.new(0, 0, -1)
				local flatRight = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z)
				flatRight = flatRight.Magnitude > 0.001 and flatRight.Unit or Vector3.new(1, 0, 0)

				-- Convert Humanoid.MoveDirection (PC WASD + Mobile Thumbstick) into full 3D camera direction
				local moveDir = hum.MoveDirection
				local forwardAmt = moveDir:Dot(flatLook)
				local rightAmt = moveDir:Dot(flatRight)
				local move = (cf.LookVector * forwardAmt) + (cf.RightVector * rightAmt)

				if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end
				if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.yAxis end

				local spd = Panel.State["FlySpeed"] or 60
				flyBV.Velocity = move.Magnitude > 0.05 and (move.Unit * spd) or Vector3.zero
				flyBG.CFrame = cf
			end)
		else
			StopFly()
		end
	end)

	Panel.AddSlider(P_Pro, "FlySpeed", "Fly Speed", 20, 250, 60, nil, true)

	-- 3. TP Forward Button + Distance TextBox Dropdown
	local tpDistance = 30
	local tpBtn = Panel.New("TextButton", {
		Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Btn, Text = "", AutoButtonColor = false
	}, P_Pro, 9, C.Acc)
	local tpTitle = Panel.New("TextLabel", {
		Size = UDim2.new(1, -24, 0, 18), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1,
		Text = "TP Forward", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left
	}, tpBtn)
	local tpSub = Panel.New("TextLabel", {
		Size = UDim2.new(1, -24, 0, 14), Position = UDim2.new(0, 12, 0, 23), BackgroundTransparency = 1,
		Text = "Teleports 30 studs forward in your facing direction", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left
	}, tpBtn)

	tpBtn.MouseEnter:Connect(function() Panel.Tween(tpBtn, TI.H, { BackgroundColor3 = C.Acc }); Panel.Tween(tpTitle, TI.H, { TextColor3 = C.Drk }); Panel.Tween(tpSub, TI.H, { TextColor3 = C.Drk }) end)
	tpBtn.MouseLeave:Connect(function() Panel.Tween(tpBtn, TI.H, { BackgroundColor3 = C.Btn }); Panel.Tween(tpTitle, TI.H, { TextColor3 = C.Acc }); Panel.Tween(tpSub, TI.H, { TextColor3 = C.Mut }) end)

	tpBtn.MouseButton1Click:Connect(function()
		local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		if root then
			root.CFrame = root.CFrame + (root.CFrame.LookVector * tpDistance)
			Panel.Sound(4590657391, 0.35)
		end
	end)

	-- TP Distance Dropdown with TextBox
	local tpDrop = Panel.AddDropdown(P_Pro, "TP Settings", "Customize forward teleport distance (studs)")
	local distCard = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn }, tpDrop, 7)
	Panel.New("TextLabel", {
		Size = UDim2.new(0.55, 0, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1,
		Text = "TP Distance (Studs)", TextColor3 = C.Txt, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left
	}, distCard)
	local distBox = Panel.New("TextBox", {
		Size = UDim2.new(0.45, -16, 0, 24), Position = UDim2.new(0.55, 8, 0.5, -12), BackgroundColor3 = C.Side,
		Text = tostring(tpDistance), PlaceholderText = "e.g. 30", TextColor3 = C.Acc, PlaceholderColor3 = C.Mut,
		Font = Enum.Font.GothamBold, TextSize = 11, ClearTextOnFocus = false
	}, distCard, 6)

	distBox.FocusLost:Connect(function()
		local num = tonumber(distBox.Text)
		if num then
			tpDistance = math.clamp(num, 1, 1000)
			distBox.Text = tostring(tpDistance)
			tpSub.Text = "Teleports " .. tpDistance .. " studs forward in your facing direction"
		else
			distBox.Text = tostring(tpDistance)
		end
	end)
	-- 4. Hologram Decoy Clone
	local activeClone = nil
	local function ClearClone()
		if activeClone then
			activeClone:Destroy()
			activeClone = nil
		end
	end

	local cloneBtn = Panel.New("TextButton", {
		Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Btn, Text = "", AutoButtonColor = false
	}, P_Pro, 9, C.Acc)
	local cloneTitle = Panel.New("TextLabel", {
		Size = UDim2.new(1, -24, 0, 18), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1,
		Text = "Spawn Decoy Clone", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left
	}, cloneBtn)
	local cloneSub = Panel.New("TextLabel", {
		Size = UDim2.new(1, -24, 0, 14), Position = UDim2.new(0, 12, 0, 23), BackgroundTransparency = 1,
		Text = "Spawns a hologram copy of your character that runs forward", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left
	}, cloneBtn)

	cloneBtn.MouseEnter:Connect(function() Panel.Tween(cloneBtn, TI.H, { BackgroundColor3 = C.Acc }); Panel.Tween(cloneTitle, TI.H, { TextColor3 = C.Drk }); Panel.Tween(cloneSub, TI.H, { TextColor3 = C.Drk }) end)
	cloneBtn.MouseLeave:Connect(function() Panel.Tween(cloneBtn, TI.H, { BackgroundColor3 = C.Btn }); Panel.Tween(cloneTitle, TI.H, { TextColor3 = C.Acc }); Panel.Tween(cloneSub, TI.H, { TextColor3 = C.Mut }) end)

	cloneBtn.MouseButton1Click:Connect(function()
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not char or not root then return end

		ClearClone()
		char.Archivable = true
		local clone = char:Clone()
		char.Archivable = false
		if not clone then return end

		clone.Name = LP.Name .. "_Decoy"
		-- Remove client scripts/sounds from the clone so it doesn't duplicate UI or controls
		for _, desc in ipairs(clone:GetDescendants()) do
			if desc:IsA("LocalScript") or desc:IsA("Script") or desc:IsA("Sound") then
				desc:Destroy()
			elseif desc:IsA("BasePart") then
				desc.CanCollide = (desc.Name == "Torso" or desc.Name == "UpperTorso" or desc.Name == "LowerTorso")
			end
		end

		-- Add a sleek cyber hologram outline
		local hl = Instance.new("Highlight")
		hl.FillColor = C.Acc
		hl.OutlineColor = C.Wht
		hl.FillTransparency = 0.55
		hl.OutlineTransparency = 0.1
		hl.Parent = clone

		clone:PivotTo(root.CFrame * CFrame.new(0, 0, -3))
		clone.Parent = workspace
		activeClone = clone
		Panel.Sound(4590657391, 0.4)

		-- Make the decoy sprint forward in the direction you were facing
		local cloneHum = clone:FindFirstChildOfClass("Humanoid")
		if cloneHum then
			cloneHum.WalkSpeed = 24
			local targetPos = root.Position + (root.CFrame.LookVector * 65)
			cloneHum:MoveTo(targetPos)
		end

		-- Auto-despawn after 99999 seconds
		task.delay(99999, function()
			if activeClone == clone then
				ClearClone()
			end
		end)
	end)

-- =============================================================================
-- COMBAT MODULE: RESPONSIVE AIM ASSIST (WORKS STANDING STILL, MOVING & MOBILE)
-- =============================================================================
do
	local P_Combat = Panel.AddTab("Combat")
	local aimConn = nil

	local fovRing = Panel.New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 240, 0, 240),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 2
	}, Gui, UDim.new(1, 0), C.Acc)
	local ringStroke = fovRing:FindFirstChildOfClass("UIStroke")
	if ringStroke then ringStroke.Transparency = 0.65; ringStroke.Thickness = 1.5 end

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude

	local function IsTargetVisible(targetChar, targetPart)
		local myChar = LP.Character
		if not myChar then return false end
		rayParams.FilterDescendantsInstances = { myChar, targetChar }
		local origin = Cam.CFrame.Position
		local dir = targetPart.Position - origin
		return workspace:Raycast(origin, dir, rayParams) == nil
	end

	local function GetClosestTarget(fovRadius)
		local bestPart, bestDist = nil, fovRadius
		local screenCenter = Cam.ViewportSize * 0.5
		local teamCheck = Panel.State["TeamCheck"] == true
		local wallCheck = Panel.State["WallCheck"] == true

		for _, model in ipairs(workspace:GetDescendants()) do
			if model:IsA("Model") and model ~= LP.Character then
				local hum = model:FindFirstChildOfClass("Humanoid")
				local aimPart = model:FindFirstChild("Head") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso")
				if hum and hum.Health > 0 and aimPart then
					local plr = Players:GetPlayerFromCharacter(model)
					local isTeammate = teamCheck and plr and LP.Team and (plr.Team == LP.Team)
					if not isTeammate then
						local screenPos = Cam:WorldToViewportPoint(aimPart.Position)
						if screenPos.Z > 0 then
							local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
							if dist <= bestDist and (not wallCheck or IsTargetVisible(model, aimPart)) then
								bestDist = dist
								bestPart = aimPart
							end
						end
					end
				end
			end
		end
		return bestPart
	end

	Panel.AddToggle(P_Combat, "AimAssist", "Aim Assist", "Continuously assists aim on targets inside the FOV ring", function(on)
		fovRing.Visible = on and (Panel.State["ShowFov"] == true)
		if on then
			if aimConn then return end
			aimConn = RunService.RenderStepped:Connect(function(dt)
				local fov = Panel.State["AimFov"] or 120
				fovRing.Size = UDim2.new(0, fov * 2, 0, fov * 2)
				fovRing.Visible = Panel.State["ShowFov"] == true

				local target = GetClosestTarget(fov)
				if target then
					local strength = math.clamp((Panel.State["AimStrength"] or 75) / 100, 0.05, 1)
					local smoothness = math.max(1, Panel.State["AimSmoothness"] or 4)

					local targetLook = CFrame.lookAt(Cam.CFrame.Position, target.Position)
					local weightedGoal = Cam.CFrame:Lerp(targetLook, strength)
					local alpha = 1 - math.pow(0.5, (dt * 60) / smoothness)
					Cam.CFrame = Cam.CFrame:Lerp(weightedGoal, alpha)
				end
			end)
		elseif aimConn then
			aimConn:Disconnect(); aimConn = nil
		end
	end)

	Panel.AddToggle(P_Combat, "TeamCheck", "Team Check", "Ignores teammates during team battle modes", nil)
	Panel.AddToggle(P_Combat, "WallCheck", "Wall Check", "Only targets enemies in direct line of sight", nil)

	Panel.AddToggle(P_Combat, "ShowFov", "Show FOV Circle", "Displays the targeting radius ring on screen", function(on)
		fovRing.Visible = on and (Panel.State["AimAssist"] == true)
	end)

	Panel.AddSlider(P_Combat, "AimFov", "FOV Circle Size", 40, 300, 130, function(val)
		fovRing.Size = UDim2.new(0, val * 2, 0, val * 2)
	end, true)

	Panel.AddSlider(P_Combat, "AimStrength", "Assist Strength (%)", 10, 100, 75, nil, true)
	Panel.AddSlider(P_Combat, "AimSmoothness", "Smoothness", 1, 20, 4, nil, true)

	Panel.OnUnload(function()
		if aimConn then aimConn:Disconnect(); aimConn = nil end
		if fovRing then fovRing:Destroy() end
	end)
end
-- =============================================================================
-- MOVEMENT ADD-ON: VELOCITY ASSIST (CFRAME PHASE STEP THROUGH BARRIERS)
-- =============================================================================
do
	local P_MoveTarget = Panel.Pages.Movement
	local velConn = nil

	local function CleanupVelAssist()
		if velConn then velConn:Disconnect(); velConn = nil end
	end

	Panel.AddSection(P_MoveTarget, "Barrier Bypass")

	Panel.AddToggle(P_MoveTarget, "VelAssist", "Velocity Assist", "Phases smoothly through thick barriers while moving", function(on)
		if on then
			if velConn then return end
			velConn = RunService.Heartbeat:Connect(function(dt)
				local char = LP.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if not root or not hum then return end

				-- Keep all character parts non-collidable while active
				for _, part in ipairs(char:GetDescendants()) do
					if part:IsA("BasePart") and part.CanCollide then
						part.CanCollide = false
					end
				end

				local dir = hum.MoveDirection
				local pushSpeed = Panel.State["VelPower"] or 35
				if dir.Magnitude > 0.05 then
					-- Direct CFrame step bypasses physics collision pushback from thick barriers
					local step = Vector3.new(dir.X, 0, dir.Z).Unit * (pushSpeed * dt)
					root.CFrame = root.CFrame + step
					root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
				end

				-- Void fall protection
				if root.Position.Y < -10 then
					root.AssemblyLinearVelocity = Vector3.zero
					root.CFrame = CFrame.new(root.Position.X, 15, root.Position.Z)
				end
			end)
		else
			CleanupVelAssist()
			local char = LP.Character
			if char then
				for _, part in ipairs(char:GetDescendants()) do
					if part:IsA("BasePart") and (part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head") then
						part.CanCollide = true
					end
				end
			end
		end
	end)

	Panel.AddSlider(P_MoveTarget, "VelPower", "Phase Speed", 10, 120, 35, nil, true)

	Panel.OnUnload(CleanupVelAssist)
end
-- =============================================================================
-- GENERAL TAB ADD-ON: SCRIPT INSPECTOR & CONSOLE LOGGER
-- =============================================================================
do
	local P_Gen = Panel.Pages.General

	Panel.AddSection(P_Gen, "Script Inspector & Console")

	local logCard = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 176), BackgroundColor3 = C.Side }, P_Gen, 9, C.Brd)

	local urlOrCodeBox = Panel.New("TextBox", {
		Size = UDim2.new(1, -16, 0, 32), Position = UDim2.new(0, 8, 0, 8),
		BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "Paste script or https:// URL to inspect & run...",
		TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Code, TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, ClipsDescendants = true
	}, logCard, 7)
	Panel.New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, urlOrCodeBox)

	local inspectBtn = Panel.New("TextButton", {
		Size = UDim2.new(0.68, -10, 0, 26), Position = UDim2.new(0, 8, 0, 46),
		BackgroundColor3 = C.Acc, Text = "INSPECT & RUN", TextColor3 = C.Drk,
		Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false
	}, logCard, 7)

	local clearLogBtn = Panel.New("TextButton", {
		Size = UDim2.new(0.32, -10, 0, 26), Position = UDim2.new(0.68, 2, 0, 46),
		BackgroundColor3 = C.Btn, Text = "CLEAR LOG", TextColor3 = C.Mut,
		Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false
	}, logCard, 7)

	-- Scrollable, copyable console output box (TextEditable = false lets you select & copy text)
	local consoleScroll = Panel.New("ScrollingFrame", {
		Size = UDim2.new(1, -16, 0, 90), Position = UDim2.new(0, 8, 0, 78),
		BackgroundColor3 = C.Main, BorderSizePixel = 0, ScrollBarThickness = 3,
		ScrollBarImageColor3 = C.Brd, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.XY
	}, logCard, 7, C.Brd)

	local consoleOut = Panel.New("TextBox", {
		Size = UDim2.new(1, 0, 0, 90), AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1, Text = "-- Console output & fetched source will appear here...",
		TextColor3 = C.Suc, Font = Enum.Font.Code, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		MultiLine = true, TextEditable = false, ClearTextOnFocus = false
	}, consoleScroll)
	Panel.New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, consoleOut)

	local logs = {}
	local function AppendLog(header, body)
		local entry = string.format("[%s] %s\n%s", os.date("%H:%M:%S"), header, tostring(body))
		table.insert(logs, entry)
		consoleOut.Text = table.concat(logs, "\n" .. string.rep("-", 36) .. "\n")
		print("[ScriptInspector] " .. header .. ":\n" .. tostring(body))
	end

	inspectBtn.MouseEnter:Connect(function() Panel.Tween(inspectBtn, TI.H, { BackgroundColor3 = C.Wht }) end)
	inspectBtn.MouseLeave:Connect(function() Panel.Tween(inspectBtn, TI.H, { BackgroundColor3 = C.Acc }) end)
	clearLogBtn.MouseEnter:Connect(function() Panel.Tween(clearLogBtn, TI.H, { BackgroundColor3 = C.Hov, TextColor3 = C.Txt }) end)
	clearLogBtn.MouseLeave:Connect(function() Panel.Tween(clearLogBtn, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)

	clearLogBtn.MouseButton1Click:Connect(function()
		table.clear(logs)
		consoleOut.Text = "-- Console cleared."
	end)

	-- Builds a sandboxed environment that logs any HttpService:GetAsync or loadstring source
	local function CreateInspectedEnv()
		local baseEnv = getfenv(0)
		local httpProxy = setmetatable({
			GetAsync = function(_, url, ...)
				AppendLog("HTTP GET REQUEST", url)
				local result = HttpService:GetAsync(url, ...)
				AppendLog("FETCHED SOURCE (" .. #result .. " chars)", result)
				return result
			end
		}, {
			__index = function(_, k)
				local v = HttpService[k]
				if type(v) == "function" then
					return function(_, ...) return v(HttpService, ...) end
				end
				return v
			end
		})

		local gameProxy = setmetatable({
			GetService = function(_, serviceName)
				if serviceName == "HttpService" then return httpProxy end
				return game:GetService(serviceName)
			end
		}, {
			__index = function(_, k)
				local v = game[k]
				if type(v) == "function" then
					return function(_, ...) return v(game, ...) end
				end
				return v
			end
		})

		local env = {
			game = gameProxy,
			loadstring = function(chunk, chunkName)
				AppendLog("LOADSTRING CAPTURED (" .. #tostring(chunk) .. " chars)", chunk)
				local fn, err = loadstring(chunk, chunkName)
				if fn then setfenv(fn, getfenv(1)) end
				return fn, err
			end,
			print = function(...)
				local parts = {}
				for i = 1, select("#", ...) do table.insert(parts, tostring(select(i, ...))) end
				AppendLog("PRINT", table.concat(parts, "\t"))
			end,
			warn = function(...)
				local parts = {}
				for i = 1, select("#", ...) do table.insert(parts, tostring(select(i, ...))) end
				AppendLog("WARN", table.concat(parts, "\t"))
			end
		}
		return setmetatable(env, { __index = baseEnv })
	end

	inspectBtn.MouseButton1Click:Connect(function()
		local raw = urlOrCodeBox.Text:match("^%s*(.-)%s*$")
		if raw == "" then return end

		-- If a direct URL is pasted, fetch its source first so you can inspect it
		if raw:match("^https?://") then
			local ok, fetched = pcall(function() return HttpService:GetAsync(raw) end)
			if not ok then
				AppendLog("HTTP ERROR", fetched)
				Panel.Sound(550209561, 0.4)
				return
			end
			AppendLog("FETCHED URL SOURCE (" .. #fetched .. " chars)", fetched)
			raw = fetched
		else
			AppendLog("EXECUTING INPUT SOURCE", raw)
		end

		local fn, compileErr = loadstring(raw)
		if not fn then
			AppendLog("SYNTAX ERROR", compileErr)
			Panel.Sound(550209561, 0.4)
			return
		end

		setfenv(fn, CreateInspectedEnv())
		local ok, runErr = pcall(fn)
		if ok then
			AppendLog("STATUS", "Finished execution cleanly.")
			Panel.Sound(4590657391, 0.4)
		else
			AppendLog("RUNTIME ERROR", runErr)
			Panel.Sound(550209561, 0.4)
		end
	end)
end

-- =============================================================================
-- ECLIPSE v2.0 EXPANSION - PART 1: BRANDING, SIZE, CONFIG FIXES, THEME & KEYBIND
-- =============================================================================
do
	local TeleportService = game:GetService("TeleportService")

	-- 1. Upgrade Window Branding & Dimensions (540 x 370)
	Gui.Name = "EclipseUI"
	Pill.Text = "ECLIPSE"
	Pill.Size = UDim2.new(0, 96, 0, 36)
	Main.Size = UDim2.new(0, 540, 0, 370)

	-- Add ECLIPSE Header Badge to Sidebar
	local brandHdr = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = -10 }, TabList)
	local brandTitle = Panel.New("TextLabel", { Size = UDim2.new(0.7, 0, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, Text = "ECLIPSE", TextColor3 = C.Acc, Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left }, brandHdr)
	local brandVer = Panel.New("TextLabel", { Size = UDim2.new(0.3, -4, 0, 18), Position = UDim2.new(0.7, 0, 0.5, -9), BackgroundColor3 = C.Btn, Text = "v2.0", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 9 }, brandHdr, 5)

	-- 2. Upgrade Settings Tab: Clear Auto-Load Button, 2-Step Delete Confirmation, Theme & Keybind
	local P_Set = Panel.Pages.Settings

	-- Add a dedicated "Clear Auto-Load" button to the Config Manager card
	for _, desc in ipairs(P_Set:GetDescendants()) do
		if desc:IsA("TextLabel") and desc.Text:find("Auto%-Load") and desc.Parent and desc.Parent:IsA("Frame") then
			local pill = desc.Parent
			desc.Size = UDim2.new(1, -82, 1, 0)
			local clearAutoBtn = Panel.New("TextButton", {
				Size = UDim2.new(0, 68, 0, 18), Position = UDim2.new(1, -72, 0.5, -9),
				BackgroundColor3 = C.Side, Text = "Clear Auto", TextColor3 = C.Dng,
				Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false
			}, pill, 5)
			clearAutoBtn.MouseEnter:Connect(function() Panel.Tween(clearAutoBtn, TI.H, { BackgroundColor3 = C.Dng, TextColor3 = C.Wht }) end)
			clearAutoBtn.MouseLeave:Connect(function() Panel.Tween(clearAutoBtn, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Dng }) end)
			clearAutoBtn.MouseButton1Click:Connect(function()
				App.SaveData.AutoLoad = nil
				pcall(function() if writefile then writefile("ModernPanelConfigs/saves.json", HttpService:JSONEncode(App.SaveData)) end end)
				desc.Text = "Auto-Load: None"
				desc.TextColor3 = C.Mut
				for _, r in ipairs(P_Set:GetDescendants()) do
					if r:IsA("TextButton") and r.Text == "Auto ✓" then
						r.Text = "Auto"; r.BackgroundColor3 = C.Side; r.TextColor3 = C.Mut
					end
				end
				Panel.Notify("Eclipse", "Auto-Load cleared!", 2)
			end)
			break
		end
	end

	-- Upgrade Saved Profile Delete ("×") Buttons with 2-Step Confirmation ("Sure?")
	local function PatchDeleteButtons()
		for _, btn in ipairs(P_Set:GetDescendants()) do
			if btn:IsA("TextButton") and btn.Text == "×" and not btn:GetAttribute("ConfirmPatched") then
				btn:SetAttribute("ConfirmPatched", true)
				local row = btn.Parent
				local nameLbl = row and row:FindFirstChildOfClass("TextLabel")
				local rawName = nameLbl and nameLbl.Text:gsub("^★%s*", "") or ""
				local armed = false

				-- Intercept click by placing a confirmation overlay button right over the original "×"
				local safeDel = Panel.New("TextButton", {
					Size = btn.Size, Position = btn.Position, BackgroundColor3 = C.Side,
					Text = "×", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, ZIndex = btn.ZIndex + 2
				}, row, 6)
				btn.Visible = false

				safeDel.MouseButton1Click:Connect(function()
					if not armed then
						armed = true
						safeDel.Text = "Sure?"
						safeDel.Size = UDim2.new(0, 42, 0, 24)
						safeDel.Position = UDim2.new(1, -48, 0.5, -12)
						Panel.Tween(safeDel, TI.H, { BackgroundColor3 = C.Dng, TextColor3 = C.Wht })
						task.delay(3, function()
							if armed and safeDel.Parent then
								armed = false
								safeDel.Text = "×"
								safeDel.Size = UDim2.new(0, 24, 0, 24)
								safeDel.Position = UDim2.new(1, -30, 0.5, -12)
								Panel.Tween(safeDel, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Dng })
							end
						end)
					else
						App.SaveData.Configs[rawName] = nil
						if App.SaveData.AutoLoad == rawName then App.SaveData.AutoLoad = nil end
						pcall(function() if writefile then writefile("ModernPanelConfigs/saves.json", HttpService:JSONEncode(App.SaveData)) end end)
						if row then row:Destroy() end
						Panel.Notify("Eclipse", "Deleted profile: " .. rawName, 2)
					end
				end)
			end
		end
	end
	PatchDeleteButtons()
	P_Set.DescendantAdded:Connect(function() task.defer(PatchDeleteButtons) end)

	-- Theme Color Switcher & Keybind Section in Settings
	Panel.AddSection(P_Set, "Customization & Keybind")

	local Themes = {
		{ Name = "Sky Blue", Col = Color3.fromRGB(56, 189, 248) },
		{ Name = "Cyber Purple", Col = Color3.fromRGB(168, 85, 247) },
		{ Name = "Matrix Green", Col = Color3.fromRGB(34, 197, 94) },
		{ Name = "Crimson", Col = Color3.fromRGB(244, 63, 94) },
		{ Name = "Gold", Col = Color3.fromRGB(250, 204, 21) },
	}

	local function ApplyThemeColor(col)
		local oldAcc = C.Acc
		C.Acc = col
		brandTitle.TextColor3 = col
		brandVer.TextColor3 = col
		Pill.TextColor3 = col
		local pillStroke = Pill:FindFirstChildOfClass("UIStroke")
		if pillStroke then pillStroke.Color = col end
		for _, t in ipairs(App.Tabs) do if t.I then t.I.BackgroundColor3 = col end end
		for _, desc in ipairs(Gui:GetDescendants()) do
			if desc:IsA("TextLabel") or desc:IsA("TextButton") then
				if desc.TextColor3 == oldAcc then desc.TextColor3 = col end
			elseif desc:IsA("UIStroke") then
				if desc.Color == oldAcc then desc.Color = col end
			end
		end
	end

	local themeDrop = Panel.AddDropdown(P_Set, "Theme Color", "Switch Eclipse accent color")
	for _, th in ipairs(Themes) do
		local tBtn = Panel.New("TextButton", {
			Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = C.Btn,
			Text = "   " .. th.Name, TextColor3 = th.Col, Font = Enum.Font.GothamBold,
			TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false
		}, themeDrop, 7)
		tBtn.MouseButton1Click:Connect(function()
			ApplyThemeColor(th.Col)
			Panel.Sound(4590657391, 0.35)
		end)
	end

	-- Toggle Keybind Selector (Default: RightShift)
	local toggleKey = Enum.KeyCode.RightShift
	local listeningKey = false
	local keyCard = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.Btn }, P_Set, 9)
	Panel.New("TextLabel", { Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "Menu Toggle Keybind", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, keyCard)
	local keyBtn = Panel.New("TextButton", { Size = UDim2.new(0.4, -18, 0, 24), Position = UDim2.new(0.6, 6, 0.5, -12), BackgroundColor3 = C.Side, Text = toggleKey.Name, TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, keyCard, 6)

	keyBtn.MouseButton1Click:Connect(function()
		listeningKey = true
		keyBtn.Text = "Press any key..."
		keyBtn.TextColor3 = C.Wht
	end)

	local keyConn = UIS.InputBegan:Connect(function(inp, gp)
		if listeningKey and inp.UserInputType == Enum.UserInputType.Keyboard then
			listeningKey = false
			toggleKey = inp.KeyCode
			keyBtn.Text = toggleKey.Name
			keyBtn.TextColor3 = C.Acc
			return
		end
		if not gp and inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == toggleKey then
			if Main.Visible then
				-- Trigger Minimize
				for _, b in ipairs(Ctrls:GetChildren()) do if b:IsA("TextButton") and b.Text == "–" then firesignal(b.MouseButton1Click) end end
				if Main.Visible then Main.Visible = false; Pill.Visible = true; PScale.Scale = 1 end
			else
				Pill.Visible = false; Main.Visible = true; MScale.Scale = 1; Main.BackgroundTransparency = 0
			end
		end
	end)

	-- Rejoin Server Button
	local rejoinBtn = Panel.New("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn, Text = "Rejoin Server", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, P_Set, 8, C.Acc)
	rejoinBtn.MouseEnter:Connect(function() Panel.Tween(rejoinBtn, TI.H, { BackgroundColor3 = C.Acc, TextColor3 = C.Drk }) end)
	rejoinBtn.MouseLeave:Connect(function() Panel.Tween(rejoinBtn, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Acc }) end)
	rejoinBtn.MouseButton1Click:Connect(function()
		Panel.Notify("Eclipse", "Rejoining server...", 3)
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
	end)

	Panel.OnUnload(function()
		if keyConn then keyConn:Disconnect() end
	end)
end
-- =============================================================================
-- ECLIPSE v2.0 EXPANSION - PART 2: WORLD & TELEPORTS TAB
-- =============================================================================
do
	local P_World = Panel.AddTab("World")
	local waypoints = {}
	local spectatingPlr = nil
	local defaultGravity = workspace.Gravity
	local defaultClock = Lighting.ClockTime

	Panel.AddSection(P_World, "Environment")

	Panel.AddSlider(P_World, "WorldGravity", "Workspace Gravity", 20, 300, math.floor(defaultGravity), function(val)
		workspace.Gravity = val
	end, true)

	Panel.AddSlider(P_World, "WorldTime", "Time of Day (Hour)", 0, 24, math.floor(defaultClock), function(val)
		Lighting.ClockTime = val
	end, true)

	-- Custom Waypoint Saver
	Panel.AddSection(P_World, "Waypoints")

	local wpCard = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Side }, P_World, 9, C.Brd)
	local wpInput = Panel.New("TextBox", { Size = UDim2.new(0.68, -10, 0, 28), Position = UDim2.new(0, 8, 0.5, -14), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "Waypoint name (e.g. Arena)...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, wpCard, 7)
	Panel.New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, wpInput)
	local wpSaveBtn = Panel.New("TextButton", { Size = UDim2.new(0.32, -10, 0, 28), Position = UDim2.new(0.68, 2, 0.5, -14), BackgroundColor3 = C.Wht, Text = "SAVE POS", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, wpCard, 7)

	local wpList, resizeWpDrop = Panel.AddDropdown(P_World, "Saved Waypoints", "Teleport to saved map locations")

	local function RefreshWaypoints()
		for _, ch in ipairs(wpList:GetChildren()) do if ch:IsA("Frame") then ch:Destroy() end end
		for name, cf in pairs(waypoints) do
			local row = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = C.Btn }, wpList, 7)
			Panel.New("TextLabel", { Size = UDim2.new(1, -86, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = name, TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, row)
			local tpB = Panel.New("TextButton", { Size = UDim2.new(0, 46, 0, 22), Position = UDim2.new(1, -78, 0.5, -11), BackgroundColor3 = C.Side, Text = "TP", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 5)
			local delB = Panel.New("TextButton", { Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -28, 0.5, -11), BackgroundColor3 = C.Side, Text = "×", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, row, 5)

			tpB.MouseButton1Click:Connect(function()
				local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				if root then root.CFrame = cf; Panel.Sound(4590657391, 0.35) end
			end)
			delB.MouseButton1Click:Connect(function()
				waypoints[name] = nil; RefreshWaypoints()
			end)
		end
		resizeWpDrop()
	end

	wpSaveBtn.MouseButton1Click:Connect(function()
		local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		local name = wpInput.Text:match("^%s*(.-)%s*$")
		if not root or name == "" then return end
		waypoints[name] = root.CFrame
		wpInput.Text = ""
		RefreshWaypoints()
		Panel.Notify("Eclipse", "Saved waypoint: " .. name, 2)
	end)

	-- Player Teleport & Spectate List
	Panel.AddSection(P_World, "Players")
	local plrList, resizePlrDrop = Panel.AddDropdown(P_World, "Server Players", "Teleport to or Spectate players")

	local function StopSpectate()
		spectatingPlr = nil
		local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
		if hum then Cam.CameraSubject = hum end
	end

	local function RefreshPlayerList()
		for _, ch in ipairs(plrList:GetChildren()) do if ch:IsA("Frame") then ch:Destroy() end end
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LP then
				local row = Panel.New("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Btn }, plrList, 7)
				Panel.New("TextLabel", { Size = UDim2.new(1, -112, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = plr.DisplayName, TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, row)
				local tpB = Panel.New("TextButton", { Size = UDim2.new(0, 42, 0, 22), Position = UDim2.new(1, -106, 0.5, -11), BackgroundColor3 = C.Side, Text = "TP", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 5)
				local specB = Panel.New("TextButton", { Size = UDim2.new(0, 56, 0, 22), Position = UDim2.new(1, -60, 0.5, -11), BackgroundColor3 = spectatingPlr == plr and C.Wht or C.Side, Text = spectatingPlr == plr and "Stop" or "Spec", TextColor3 = spectatingPlr == plr and C.Drk or C.Mut, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, row, 5)

				tpB.MouseButton1Click:Connect(function()
					local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
					local tRoot = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
					if myRoot and tRoot then myRoot.CFrame = tRoot.CFrame * CFrame.new(0, 0, 3); Panel.Sound(4590657391, 0.35) end
				end)
				specB.MouseButton1Click:Connect(function()
					if spectatingPlr == plr then
						StopSpectate()
					else
						local tHum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
						if tHum then spectatingPlr = plr; Cam.CameraSubject = tHum end
					end
					RefreshPlayerList()
				end)
			end
		end
		resizePlrDrop()
	end

	local pJoinConn = Players.PlayerAdded:Connect(RefreshPlayerList)
	local pLeaveConn = Players.PlayerRemoving:Connect(function(p) if spectatingPlr == p then StopSpectate() end; task.defer(RefreshPlayerList) end)
	RefreshPlayerList()

	Panel.OnUnload(function()
		StopSpectate()
		workspace.Gravity = defaultGravity
		Lighting.ClockTime = defaultClock
		if pJoinConn then pJoinConn:Disconnect() end
		if pLeaveConn then pLeaveConn:Disconnect() end
	end)
end
-- =============================================================================
-- ECLIPSE v2.0 EXPANSION - PART 3: CAMERA, UTILITIES & COMBAT SUITE
-- =============================================================================
do
	local VirtualUser = game:GetService("VirtualUser")
	local P_Vis = Panel.Pages.Visuals
	local P_Pro = Panel.Pages.Pro or Panel.AddTab("Pro")
	local P_Combat = Panel.Pages.Combat or Panel.AddTab("Combat")
	local extraConns = {}

	-- 1. Visuals Upgrades: Camera FOV Slider & Cyber Crosshair
	Panel.AddSection(P_Vis, "Camera & HUD")

	local defaultFov = Cam.FieldOfView
	Panel.AddSlider(P_Vis, "CamFov", "Camera FOV", 70, 120, math.floor(defaultFov), function(val)
		Cam.FieldOfView = val
	end, true)

	local crossFrame = Panel.New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 20, 0, 20), BackgroundTransparency = 1, Visible = false, ZIndex = 3 }, Gui)
	Panel.New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 16, 0, 2), BackgroundColor3 = C.Acc, BorderSizePixel = 0 }, crossFrame)
	Panel.New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 2, 0, 16), BackgroundColor3 = C.Acc, BorderSizePixel = 0 }, crossFrame)

	Panel.AddToggle(P_Vis, "Crosshair", "Cyber Crosshair", "Displays a clean center-screen aiming reticle", function(on)
		crossFrame.Visible = on
		for _, line in ipairs(crossFrame:GetChildren()) do if line:IsA("Frame") then line.BackgroundColor3 = C.Acc end end
	end)

	-- 2. Pro Utilities: Anti-AFK, Click-TP & Freecam
	Panel.AddSection(P_Pro, "Pro Utilities")

	Panel.AddToggle(P_Pro, "AntiAfk", "Anti-AFK", "Prevents idle disconnect while farming XP", function(on)
		if on then
			if extraConns.Afk then return end
			extraConns.Afk = LP.Idled:Connect(function()
				pcall(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end)
			end)
		elseif extraConns.Afk then
			extraConns.Afk:Disconnect(); extraConns.Afk = nil
		end
	end)

	Panel.AddToggle(P_Pro, "ClickTp", "Click-TP", "Hold Ctrl + Left Click (or Tap on mobile) to teleport", function(on)
		if on then
			if extraConns.ClickTp then return end
			extraConns.ClickTp = UIS.InputBegan:Connect(function(inp, gp)
				if gp then return end
				local isCtrlClick = (inp.UserInputType == Enum.UserInputType.MouseButton1 and UIS:IsKeyDown(Enum.KeyCode.LeftControl))
				local isTouchTap = (inp.UserInputType == Enum.UserInputType.Touch)
				if isCtrlClick or isTouchTap then
					local ray = Cam:ViewportPointToRay(inp.Position.X, inp.Position.Y)
					local params = RaycastParams.new()
					params.FilterType = Enum.RaycastFilterType.Exclude
					params.FilterDescendantsInstances = { LP.Character }
					local res = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
					local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
					if res and root then
						root.CFrame = CFrame.new(res.Position + Vector3.new(0, 3, 0))
						Panel.Sound(4590657391, 0.3)
					end
				end
			end)
		elseif extraConns.ClickTp then
			extraConns.ClickTp:Disconnect(); extraConns.ClickTp = nil
		end
	end)

	-- Freecam Mode
	local fcPos = Vector3.zero
	local function StopFreecam()
		if extraConns.Freecam then extraConns.Freecam:Disconnect(); extraConns.Freecam = nil end
		Cam.CameraType = Enum.CameraType.Custom
		local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		if root then root.Anchored = false end
	end

	Panel.AddToggle(P_Pro, "Freecam", "Freecam", "Detach camera to scout the map while character stays safe", function(on)
		if on then
			if extraConns.Freecam then return end
			fcPos = Cam.CFrame.Position
			Cam.CameraType = Enum.CameraType.Scriptable
			local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
			if root then root.Anchored = true end

			extraConns.Freecam = RunService.RenderStepped:Connect(function(dt)
				local cf = Cam.CFrame
				local move = Vector3.zero
				if UIS:IsKeyDown(Enum.KeyCode.W) then move += cf.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cf.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.D) then move += cf.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cf.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.E) or UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end
				if UIS:IsKeyDown(Enum.KeyCode.Q) or UIS:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.yAxis end

				local spd = (UIS:IsKeyDown(Enum.KeyCode.LeftControl) and 140 or 65)
				if move.Magnitude > 0 then fcPos += move.Unit * spd * dt end
				Cam.CFrame = CFrame.new(fcPos) * (cf - cf.Position)
			end)
		else
			StopFreecam()
		end
	end)

	-- 3. Upgraded Combat Suite (Aim Assist + Target Part Selector + Auto-Trigger)
	local fovRing = Panel.New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 260, 0, 260), BackgroundTransparency = 1, Visible = false, ZIndex = 2 }, Gui, UDim.new(1, 0), C.Acc)
	local rStroke = fovRing:FindFirstChildOfClass("UIStroke"); if rStroke then rStroke.Transparency = 0.65; rStroke.Thickness = 1.5 end

	local aimPartMode = "Head"
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude

	local function IsVisible(char, part)
		if not LP.Character then return false end
		rayParams.FilterDescendantsInstances = { LP.Character, char }
		return workspace:Raycast(Cam.CFrame.Position, part.Position - Cam.CFrame.Position, rayParams) == nil
	end

	local function GetTarget(fovRadius)
		local bestPart, bestDist = nil, fovRadius
		local center = Cam.ViewportSize * 0.5
		local teamChk = Panel.State["TeamCheck"] == true
		local wallChk = Panel.State["WallCheck"] == true

		for _, model in ipairs(workspace:GetDescendants()) do
			if model:IsA("Model") and model ~= LP.Character then
				local hum = model:FindFirstChildOfClass("Humanoid")
				local part = (aimPartMode == "Head" and model:FindFirstChild("Head")) or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model:FindFirstChild("Head")
				if hum and hum.Health > 0 and part then
					local plr = Players:GetPlayerFromCharacter(model)
					if not (teamChk and plr and LP.Team and plr.Team == LP.Team) then
						local sp = Cam:WorldToViewportPoint(part.Position)
						if sp.Z > 0 then
							local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
							if d <= bestDist and (not wallChk or IsVisible(model, part)) then
								bestDist = d; bestPart = part
							end
						end
					end
				end
			end
		end
		return bestPart
	end

	Panel.AddToggle(P_Combat, "AimAssist", "Aim Assist", "Tracks visible targets inside the FOV ring", function(on)
		fovRing.Visible = on and (Panel.State["ShowFov"] == true)
		if on then
			if extraConns.Aim then return end
			extraConns.Aim = RunService.RenderStepped:Connect(function(dt)
				local fov = Panel.State["AimFov"] or 130
				fovRing.Size = UDim2.new(0, fov * 2, 0, fov * 2)
				fovRing.Visible = Panel.State["ShowFov"] == true
				local rs = fovRing:FindFirstChildOfClass("UIStroke"); if rs then rs.Color = C.Acc end

				local target = GetTarget(fov)
				if target then
					local str = math.clamp((Panel.State["AimStrength"] or 75) / 100, 0.05, 1)
					local smt = math.max(1, Panel.State["AimSmoothness"] or 4)
					local goal = Cam.CFrame:Lerp(CFrame.lookAt(Cam.CFrame.Position, target.Position), str)
					Cam.CFrame = Cam.CFrame:Lerp(goal, 1 - math.pow(0.5, (dt * 60) / smt))

					-- Auto-Trigger: activates equipped tool when crosshair is close to target
					if Panel.State["AutoTrigger"] == true then
						local sp = Cam:WorldToViewportPoint(target.Position)
						if (Vector2.new(sp.X, sp.Y) - (Cam.ViewportSize * 0.5)).Magnitude <= 28 then
							local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
							if tool then tool:Activate() end
						end
					end
				end
			end)
		elseif extraConns.Aim then
			extraConns.Aim:Disconnect(); extraConns.Aim = nil
		end
	end)

	-- Target Part Selector Button (Head / Torso)
	local partBtn = Panel.New("TextButton", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.Btn, Text = "Target Part: Head", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, P_Combat, 8, C.Brd)
	partBtn.MouseButton1Click:Connect(function()
		aimPartMode = (aimPartMode == "Head") and "Torso" or "Head"
		partBtn.Text = "Target Part: " .. aimPartMode
		Panel.Sound(4590657391, 0.3)
	end)

	Panel.AddToggle(P_Combat, "AutoTrigger", "Auto-Trigger", "Automatically fires/swings equipped weapon when aimed on target", nil)
	Panel.AddToggle(P_Combat, "TeamCheck", "Team Check", "Ignores teammates in team battle modes", nil)
	Panel.AddToggle(P_Combat, "WallCheck", "Wall Check", "Only targets enemies in direct line of sight", nil)
	Panel.AddToggle(P_Combat, "ShowFov", "Show FOV Circle", "Displays the targeting ring on screen", function(on)
		fovRing.Visible = on and (Panel.State["AimAssist"] == true)
	end)
	Panel.AddSlider(P_Combat, "AimFov", "FOV Circle Size", 40, 300, 130, function(val) fovRing.Size = UDim2.new(0, val * 2, 0, val * 2) end, true)
	Panel.AddSlider(P_Combat, "AimStrength", "Assist Strength (%)", 10, 100, 75, nil, true)
	Panel.AddSlider(P_Combat, "AimSmoothness", "Smoothness", 1, 20, 4, nil, true)

	Panel.OnUnload(function()
		for _, c in pairs(extraConns) do c:Disconnect() end
		StopFreecam()
		Cam.FieldOfView = defaultFov
		if crossFrame then crossFrame:Destroy() end
		if fovRing then fovRing:Destroy() end
	end)
end



	Panel.OnUnload(function()
		for _, c in pairs(proConns) do c:Disconnect() end
		StopFly()
	end)
end
