local Players, Lighting, RunService, TweenService, UIS, HttpService, StarterGui, SoundService, TeleportService, VirtualUser = game:GetService("Players"), game:GetService("Lighting"), game:GetService("RunService"), game:GetService("TweenService"), game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("StarterGui"), game:GetService("SoundService"), game:GetService("TeleportService"), game:GetService("VirtualUser")
local LP, Cam = Players.LocalPlayer, workspace.CurrentCamera
local PG = LP:WaitForChild("PlayerGui")
if PG:FindFirstChild("EclipseUI") then PG.EclipseUI:Destroy() end

local App = {
	Anim = false, Pos = UDim2.new(0.5, 0, 0.5, 0),
	State = {}, Controls = {}, Tabs = {}, Conns = {}, ExtraCleanup = {},
	EspCache = {}, SavedFps = {}, SavedLight = {},
	FbOn = false, FpsOn = false,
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

Notify("Eclipse", "Loading system...", 2)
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

local Gui = N("ScreenGui", { Name = "EclipseUI", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, PG)
local OverlayLayer = N("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1 }, Gui)
local Pill = N("TextButton", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.06, 0, 0.14, 0), Size = UDim2.new(0, 96, 0, 36), BackgroundColor3 = C.Side, Text = "ECLIPSE", TextColor3 = C.Acc, TextSize = 12, Font = Enum.Font.GothamBold, AutoButtonColor = false, Visible = false, ZIndex = 10 }, Gui, UDim.new(1, 0), C.Acc)
local PScale = N("UIScale", { Scale = 0 }, Pill)
local Main = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = App.Pos, Size = UDim2.new(0, 540, 0, 370), BackgroundColor3 = C.Main, ClipsDescendants = true, Active = true, ZIndex = 5 }, Gui, 14)
local MScale, MStroke = N("UIScale", { Scale = 0.85 }, Main), N("UIStroke", { Color = C.Brd, Thickness = 1.5 }, Main)

local Side = N("Frame", { Size = UDim2.new(0, 132, 1, 0), BackgroundColor3 = C.Side, BorderSizePixel = 0 }, Main, 14)
N("Frame", { Size = UDim2.new(0, 14, 1, 0), Position = UDim2.new(1, -14, 0, 0), BackgroundColor3 = C.Side, BorderSizePixel = 0 }, Side)
N("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, 0, 0, 0), BackgroundColor3 = C.Brd, BorderSizePixel = 0 }, Side)

local TabList = N("Frame", { Position = UDim2.new(0, 10, 0, 12), Size = UDim2.new(1, -20, 1, -24), BackgroundTransparency = 1 }, Side)
N("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, TabList)

local BrandHdr = N("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = -10 }, TabList)
local BrandTitle = N("TextLabel", { Size = UDim2.new(0.68, 0, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, Text = "ECLIPSE", TextColor3 = C.Acc, Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left }, BrandHdr)
local BrandVer = N("TextLabel", { Size = UDim2.new(0.32, -4, 0, 18), Position = UDim2.new(0.68, 0, 0.5, -9), BackgroundColor3 = C.Btn, Text = "v2.0", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 9 }, BrandHdr, 5)

local Area = N("Frame", { Position = UDim2.new(0, 145, 0, 44), Size = UDim2.new(1, -157, 1, -56), BackgroundTransparency = 1 }, Main)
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
	local b = N("TextButton", { Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, -14, 0, 0), BackgroundColor3 = C.Side, Text = "   " .. name, TextColor3 = C.Mut, TextTransparency = 1, BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, N("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, TabList), 8)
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

local P1, P_Move, P_Pro, P_Combat, P2, P_World, P3 = Page(), Page(), Page(), Page(), Page(), Page(), Page()
local First = Tab("General", P1); Tab("Movement", P_Move); Tab("Pro", P_Pro); Tab("Combat", P_Combat); Tab("Visuals", P2); Tab("World", P_World); Tab("Settings", P3); First()
-- General Tab: Executor + Built-in Preset Library
do
	local Presets = {
		["Eclipse Welcome"] = [[game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Eclipse", Text = "Welcome to Eclipse v2.0!", Duration = 3 })]],
		["Quick Boost"] = [[local h = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed = 60 end]],
	}
	local card = N("Frame", { Size = UDim2.new(1, 0, 0, 154), BackgroundColor3 = C.Side }, P1, 9, C.Brd)
	local box = N("TextBox", { Size = UDim2.new(1, -16, 0, 88), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "-- Paste Luau script here...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Code, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, MultiLine = true, ClearTextOnFocus = false, ClipsDescendants = true }, card, 7)
	N("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, box)
	local st = N("TextLabel", { Size = UDim2.new(1, -16, 0, 14), Position = UDim2.new(0, 10, 0, 100), BackgroundTransparency = 1, Text = "Ready", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, card)
	local runB = N("TextButton", { Size = UDim2.new(0.68, -10, 0, 28), Position = UDim2.new(0, 8, 0, 118), BackgroundColor3 = C.Wht, Text = "EXECUTE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, card, 7)
	local clrB = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 28), Position = UDim2.new(0.68, 2, 0, 118), BackgroundColor3 = C.Btn, Text = "CLEAR", TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, card, 7)
	runB.MouseEnter:Connect(function() Tw(runB, TI.H, { BackgroundColor3 = C.Acc }) end); runB.MouseLeave:Connect(function() Tw(runB, TI.H, { BackgroundColor3 = C.Wht }) end)
	clrB.MouseEnter:Connect(function() Tw(clrB, TI.H, { BackgroundColor3 = C.Hov, TextColor3 = C.Txt }) end); clrB.MouseLeave:Connect(function() Tw(clrB, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)
	clrB.MouseButton1Click:Connect(function() box.Text = ""; st.Text = "Cleared"; st.TextColor3 = C.Mut end)
	runB.MouseButton1Click:Connect(function()
		if box.Text == "" then return end
		local fn, err = loadstring(box.Text)
		if not fn then st.Text = "Syntax Error: " .. tostring(err); st.TextColor3 = C.Dng; PlaySound(550209561, 0.4); return end
		local ok, rErr = pcall(fn)
		st.Text = ok and "Executed successfully" or ("Runtime Error: " .. tostring(rErr)); st.TextColor3 = ok and C.Suc or C.Dng
		if ok then PlaySound(4590657391, 0.45); Notify("Eclipse", "Executed successfully!", 2) else PlaySound(550209561, 0.4) end
	end)
	local pDrop = Drop(P1, "Script Presets", "Load built-in demo scripts into the editor")
	for name, code in pairs(Presets) do
		local b = N("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = C.Btn, Text = "   " .. name, TextColor3 = C.Txt, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, pDrop, 7)
		b.MouseButton1Click:Connect(function() box.Text = code; st.Text = "Loaded preset: " .. name; st.TextColor3 = C.Acc end)
	end
end

-- Movement Tab
Slider(P_Move, "WalkSpeed", "Walk Speed", 16, 200, 16, function(val) local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = val end end, true)
Toggle(P_Move, "NoAccel", "Remove Acceleration", "Instant top speed and instant stop with zero momentum", function(on)
	if on then
		App.Conns.NoAccel = App.Conns.NoAccel or RunService.RenderStepped:Connect(function()
			local char = LP.Character; local root = char and char:FindFirstChild("HumanoidRootPart"); local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not root or not hum then return end
			local dir, spd = hum.MoveDirection, App.State["WalkSpeed"] or 16
			root.AssemblyLinearVelocity = dir.Magnitude > 0 and Vector3.new(dir.X * spd, root.AssemblyLinearVelocity.Y, dir.Z * spd) or Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
		end)
	elseif App.Conns.NoAccel then App.Conns.NoAccel:Disconnect(); App.Conns.NoAccel = nil end
end)
Slider(P_Move, "JumpPower", "Jump Power", 50, 100, 50, function(val) local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.UseJumpPower = true; hum.JumpPower = val end end, true)
local function SetNoclip(on)
	if on then
		App.Conns.Noclip = App.Conns.Noclip or RunService.Stepped:Connect(function()
			local char = LP.Character; local root = char and char:FindFirstChild("HumanoidRootPart"); if not char or not root then return end
			for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end end
			if root.Position.Y < -10 then root.AssemblyLinearVelocity = Vector3.zero; root.CFrame = CFrame.new(root.Position.X, 15, root.Position.Z) end
		end)
	else
		if App.Conns.Noclip then App.Conns.Noclip:Disconnect(); App.Conns.Noclip = nil end
		local char = LP.Character; if char then for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") and (part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head") then part.CanCollide = true end end end
	end
end
Toggle(P_Move, "Noclip", "Noclip", "Walk through obstacles with void fall protection", SetNoclip)
Toggle(P_Move, "VelAssist", "Velocity Assist", "Phases smoothly through thick barriers while moving", function(on)
	if on then
		App.Conns.Vel = App.Conns.Vel or RunService.Heartbeat:Connect(function(dt)
			local char = LP.Character; local root = char and char:FindFirstChild("HumanoidRootPart"); local hum = char and char:FindFirstChildOfClass("Humanoid"); if not root or not hum then return end
			for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end end
			local dir, spd = hum.MoveDirection, App.State["VelPower"] or 35
			if dir.Magnitude > 0.05 then root.CFrame = root.CFrame + (Vector3.new(dir.X, 0, dir.Z).Unit * (spd * dt)); root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
			if root.Position.Y < -10 then root.AssemblyLinearVelocity = Vector3.zero; root.CFrame = CFrame.new(root.Position.X, 15, root.Position.Z) end
		end)
	elseif App.Conns.Vel then App.Conns.Vel:Disconnect(); App.Conns.Vel = nil end
end)
Slider(P_Move, "VelPower", "Phase Speed", 10, 120, 35, nil, true)
App.Conns.Char = LP.CharacterAdded:Connect(function(char) local hum = char:WaitForChild("Humanoid", 5); if hum then hum.WalkSpeed = App.State["WalkSpeed"] or 16; hum.UseJumpPower = true; hum.JumpPower = App.State["JumpPower"] or 50 end end)

-- Pro Tab: Inf Jump, Mobile/PC Shiftlock Fly, TP Forward, Anti-AFK, Click-TP & Freecam
do
	Toggle(P_Pro, "InfJump", "Infinite Jump", "Jump repeatedly in mid-air without touching the ground", function(on)
		if on then App.Conns.InfJ = App.Conns.InfJ or UIS.JumpRequest:Connect(function() local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end)
		elseif App.Conns.InfJ then App.Conns.InfJ:Disconnect(); App.Conns.InfJ = nil end
	end)
	local flyBV, flyBG
	local function StopFly()
		if App.Conns.Fly then App.Conns.Fly:Disconnect(); App.Conns.Fly = nil end
		if flyBV then flyBV:Destroy(); flyBV = nil end; if flyBG then flyBG:Destroy(); flyBG = nil end
		UIS.MouseBehavior = Enum.MouseBehavior.Default
		local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if h then h.PlatformStand = false; h.AutoRotate = true; h.CameraOffset = Vector3.zero end
	end
	Toggle(P_Pro, "Fly", "Fly", "Camera-locked 3D flight (mobile thumbstick & WASD)", function(on)
		if on then
			App.Conns.Fly = App.Conns.Fly or RunService.RenderStepped:Connect(function()
				local char = LP.Character; local root = char and char:FindFirstChild("HumanoidRootPart"); local hum = char and char:FindFirstChildOfClass("Humanoid"); if not root or not hum then return end
				if not flyBV or flyBV.Parent ~= root then if flyBV then flyBV:Destroy() end; flyBV = Instance.new("BodyVelocity"); flyBV.MaxForce = Vector3.new(1e6, 1e6, 1e6); flyBV.Parent = root end
				if not flyBG or flyBG.Parent ~= root then if flyBG then flyBG:Destroy() end; flyBG = Instance.new("BodyGyro"); flyBG.MaxTorque = Vector3.new(1e6, 1e6, 1e6); flyBG.P = 9e4; flyBG.Parent = root end
				hum.PlatformStand = true; hum.AutoRotate = false; hum.CameraOffset = Vector3.new(1.75, 0, 0)
				if UIS.MouseEnabled and not UIS.TouchEnabled then UIS.MouseBehavior = Enum.MouseBehavior.LockCenter end
				local cf = Cam.CFrame
				local fL = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z); fL = fL.Magnitude > 0.001 and fL.Unit or Vector3.new(0, 0, -1)
				local fR = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z); fR = fR.Magnitude > 0.001 and fR.Unit or Vector3.new(1, 0, 0)
				local md = hum.MoveDirection; local move = (cf.LookVector * md:Dot(fL)) + (cf.RightVector * md:Dot(fR))
				if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end; if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.yAxis end
				local spd = App.State["FlySpeed"] or 60; flyBV.Velocity = move.Magnitude > 0.05 and (move.Unit * spd) or Vector3.zero; flyBG.CFrame = cf
			end)
		else StopFly() end
	end)
	Slider(P_Pro, "FlySpeed", "Fly Speed", 20, 250, 60, nil, true)
	table.insert(App.ExtraCleanup, StopFly)

	local tpDist = 30
	local tpB = N("TextButton", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Btn, Text = "", AutoButtonColor = false }, P_Pro, 9, C.Acc)
local tpT = N("TextLabel", { Size = UDim2.new(1, -24, 0, 18), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1, Text = "TP Forward", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left }, tpB)
local tpS = N("TextLabel", { Size = UDim2.new(1, -24, 0, 14), Position = UDim2.new(0, 12, 0, 23), BackgroundTransparency = 1, Text = "Teleports 30 studs forward", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, tpB)
tpB.MouseButton1Click:Connect(function() local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if r then r.CFrame = r.CFrame + (r.CFrame.LookVector * tpDist); PlaySound(4590657391, 0.35) end end)
local tpDrop = Drop(P_Pro, "TP Settings", "Customize forward teleport distance")
local dCard = N("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Btn }, tpDrop, 7)
N("TextLabel", { Size = UDim2.new(0.55, 0, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = "Distance (Studs)", TextColor3 = C.Txt, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, dCard)
local dBox = N("TextBox", { Size = UDim2.new(0.45, -16, 0, 22), Position = UDim2.new(0.55, 8, 0.5, -11), BackgroundColor3 = C.Side, Text = "30", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, ClearTextOnFocus = false }, dCard, 6)
dBox.FocusLost:Connect(function() local n = tonumber(dBox.Text); if n then tpDist = math.clamp(n, 1, 1000); tpS.Text = "Teleports " .. tpDist .. " studs forward" end; dBox.Text = tostring(tpDist) end)
Toggle(P_Pro, "AntiAfk", "Anti-AFK", "Prevents idle kick while farming XP", function(on)
if on then App.Conns.Afk = App.Conns.Afk or LP.Idled:Connect(function() pcall(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end) end)
elseif App.Conns.Afk then App.Conns.Afk:Disconnect(); App.Conns.Afk = nil end
end)
Toggle(P_Pro, "ClickTp", "Click-TP", "Ctrl + Click (or Tap on mobile) to teleport", function(on)
if on then App.Conns.Ctp = App.Conns.Ctp or UIS.InputBegan:Connect(function(i, gp) if gp then return end; if (i.UserInputType == Enum.UserInputType.MouseButton1 and UIS:IsKeyDown(Enum.KeyCode.LeftControl)) or i.UserInputType == Enum.UserInputType.Touch then local ray = Cam:ViewportPointToRay(i.Position.X, i.Position.Y); local p = RaycastParams.new(); p.FilterType = Enum.RaycastFilterType.Exclude; p.FilterDescendantsInstances = { LP.Character }; local res = workspace:Raycast(ray.Origin, ray.Direction * 1000, p); local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if res and r then r.CFrame = CFrame.new(res.Position + Vector3.new(0, 3, 0)) end end end)
elseif App.Conns.Ctp then App.Conns.Ctp:Disconnect(); App.Conns.Ctp = nil end
end)
local fcPos = Vector3.zero
local function StopFc() if App.Conns.Fc then App.Conns.Fc:Disconnect(); App.Conns.Fc = nil end; Cam.CameraType = Enum.CameraType.Custom; local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if r then r.Anchored = false end end
Toggle(P_Pro, "Freecam", "Freecam", "Scout the map freely while character stays in place", function(on)
if on then fcPos = Cam.CFrame.Position; Cam.CameraType = Enum.CameraType.Scriptable; local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if r then r.Anchored = true end
App.Conns.Fc = App.Conns.Fc or RunService.RenderStepped:Connect(function(dt) local cf = Cam.CFrame; local m = Vector3.zero; if UIS:IsKeyDown(Enum.KeyCode.W) then m += cf.LookVector end; if UIS:IsKeyDown(Enum.KeyCode.S) then m -= cf.LookVector end; if UIS:IsKeyDown(Enum.KeyCode.D) then m += cf.RightVector end; if UIS:IsKeyDown(Enum.KeyCode.A) then m -= cf.RightVector end; if UIS:IsKeyDown(Enum.KeyCode.Space) then m += Vector3.yAxis end; if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then m -= Vector3.yAxis end; if m.Magnitude > 0 then fcPos += m.Unit * 75 * dt end; Cam.CFrame = CFrame.new(fcPos) * (cf - cf.Position) end)
else StopFc() end
end)
table.insert(App.ExtraCleanup, StopFc)
end
### Box 4 of 5: Combat, Visuals & World Tabs
```lua
-- Combat Tab: Aim Assist + Head/Torso + Auto-Trigger
do
	local fovRing = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 260, 0, 260), BackgroundTransparency = 1, Visible = false, ZIndex = 2 }, Gui, UDim.new(1, 0), C.Acc)
	local rs = fovRing:FindFirstChildOfClass("UIStroke"); if rs then rs.Transparency = 0.65; rs.Thickness = 1.5 end
	local aimPartMode = "Head"
	local rp = RaycastParams.new(); rp.FilterType = Enum.RaycastFilterType.Exclude
	local function IsVis(char, part) if not LP.Character then return false end; rp.FilterDescendantsInstances = { LP.Character, char }; return workspace:Raycast(Cam.CFrame.Position, part.Position - Cam.CFrame.Position, rp) == nil end
	local function GetTarget(fov)
		local best, bDist = nil, fov; local center = Cam.ViewportSize * 0.5; local tChk, wChk = App.State["TeamCheck"] == true, App.State["WallCheck"] == true
		for _, m in ipairs(workspace:GetDescendants()) do
			if m:IsA("Model") and m ~= LP.Character then
				local h = m:FindFirstChildOfClass("Humanoid"); local pt = (aimPartMode == "Head" and m:FindFirstChild("Head")) or m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso") or m:FindFirstChild("Head")
				if h and h.Health > 0 and pt then
					local p = Players:GetPlayerFromCharacter(m)
					if not (tChk and p and LP.Team and p.Team == LP.Team) then
						local sp = Cam:WorldToViewportPoint(pt.Position)
						if sp.Z > 0 then local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude; if d <= bDist and (not wChk or IsVis(m, pt)) then bDist = d; best = pt end end
					end
				end
			end
		end
		return best
	end
	Toggle(P_Combat, "AimAssist", "Aim Assist", "Tracks visible targets inside the FOV circle", function(on)
		fovRing.Visible = on and (App.State["ShowFov"] == true)
		if on then
			App.Conns.Aim = App.Conns.Aim or RunService.RenderStepped:Connect(function(dt)
				local fov = App.State["AimFov"] or 130; fovRing.Size = UDim2.new(0, fov * 2, 0, fov * 2); fovRing.Visible = App.State["ShowFov"] == true
				local s = fovRing:FindFirstChildOfClass("UIStroke"); if s then s.Color = C.Acc end
				local t = GetTarget(fov)
				if t then
					local str = math.clamp((App.State["AimStrength"] or 75) / 100, 0.05, 1); local smt = math.max(1, App.State["AimSmoothness"] or 4)
					local goal = Cam.CFrame:Lerp(CFrame.lookAt(Cam.CFrame.Position, t.Position), str)
					Cam.CFrame = Cam.CFrame:Lerp(goal, 1 - math.pow(0.5, (dt * 60) / smt))
					if App.State["AutoTrigger"] == true then local sp = Cam:WorldToViewportPoint(t.Position); if (Vector2.new(sp.X, sp.Y) - (Cam.ViewportSize * 0.5)).Magnitude <= 28 then local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool"); if tool then tool:Activate() end end end
				end
			end)
		elseif App.Conns.Aim then App.Conns.Aim:Disconnect(); App.Conns.Aim = nil end
	end)
	local pBtn = N("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn, Text = "Target Part: Head", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, P_Combat, 8, C.Brd)
	pBtn.MouseButton1Click:Connect(function() aimPartMode = (aimPartMode == "Head") and "Torso" or "Head"; pBtn.Text = "Target Part: " .. aimPartMode end)
	Toggle(P_Combat, "AutoTrigger", "Auto-Trigger", "Fires/swings equipped weapon when aimed on target", nil)
	Toggle(P_Combat, "TeamCheck", "Team Check", "Ignores teammates in team battle modes", nil)
	Toggle(P_Combat, "WallCheck", "Wall Check", "Only targets enemies in direct line of sight", nil)
	Toggle(P_Combat, "ShowFov", "Show FOV Circle", "Displays the targeting ring on screen", function(on) fovRing.Visible = on and (App.State["AimAssist"] == true) end)
	Slider(P_Combat, "AimFov", "FOV Circle Size", 40, 300, 130, function(v) fovRing.Size = UDim2.new(0, v * 2, 0, v * 2) end, true)
	Slider(P_Combat, "AimStrength", "Assist Strength (%)", 10, 100, 75, nil, true)
	Slider(P_Combat, "AimSmoothness", "Smoothness", 1, 20, 4, nil, true)
	table.insert(App.ExtraCleanup, function() fovRing:Destroy() end)
end

-- Visuals Tab: Fullbright, ESP, FOV & Crosshair
local function SetFullbright(on)
	App.FbOn = on
	if on then
		App.SavedLight = { Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows, ExposureCompensation = Lighting.ExposureCompensation }
		App.Conns.Fb = App.Conns.Fb or RunService.RenderStepped:Connect(function() if App.FbOn then Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.Brightness, Lighting.ClockTime, Lighting.GlobalShadows, Lighting.ExposureCompensation = C.Wht, C.Wht, 2, 14, false, 0 end end)
	else
		if App.Conns.Fb then App.Conns.Fb:Disconnect(); App.Conns.Fb = nil end; for k, v in pairs(App.SavedLight) do Lighting[k] = v end
	end
end
Toggle(P2, "Fullbright", "Fullbright", "Illuminates all dark areas and removes darkness", SetFullbright)

local function RemoveEspEntry(plr) local e = App.EspCache[plr]; if not e then return end; if e.hl then e.hl:Destroy() end; if e.bb then e.bb:Destroy() end; if e.box then e.box:Destroy() end; if e.line then e.line:Destroy() end; App.EspCache[plr] = nil end
local function ClearAllEsp() for plr in pairs(App.EspCache) do RemoveEspEntry(plr) end end
local function UpdateEsp()
	local S = App.State; if not (S["EspHighlight"] or S["EspNames"] or S["EspDist"] or S["EspBox"] or S["EspTracers"]) then ClearAllEsp(); return end
	local vp = Cam.ViewportSize; local orig = Vector2.new(vp.X * 0.5, vp.Y); local myR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP then
			local c = plr.Character; local r = c and c:FindFirstChild("HumanoidRootPart"); local hd = c and c:FindFirstChild("Head"); local h = c and c:FindFirstChildOfClass("Humanoid")
			if c and r and h and h.Health > 0 then
				local e = App.EspCache[plr] or {}; App.EspCache[plr] = e; local col = (plr.TeamColor and plr.TeamColor.Color) or C.Acc
				if S["EspHighlight"] then if not e.hl or e.hl.Parent ~= c then if e.hl then e.hl:Destroy() end; e.hl = N("Highlight", { Adornee = c, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillColor = col, OutlineColor = C.Wht, FillTransparency = 0.65, OutlineTransparency = 0 }, c) else e.hl.FillColor = col end elseif e.hl then e.hl:Destroy(); e.hl = nil end
				if (S["EspNames"] or S["EspDist"]) and hd then if not e.bb or e.bb.Parent ~= hd then if e.bb then e.bb:Destroy() end; e.bb = N("BillboardGui", { Adornee = hd, Size = UDim2.new(0, 180, 0, 28), StudsOffset = Vector3.new(0, 2.4, 0), AlwaysOnTop = true }, hd); e.lbl = N("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextStrokeTransparency = 0.35 }, e.bb) end; local p = {}; if S["EspNames"] then table.insert(p, plr.DisplayName) end; if S["EspDist"] and myR then table.insert(p, "[" .. math.floor((myR.Position - r.Position).Magnitude) .. "m]") end; e.lbl.Text = table.concat(p, " "); e.lbl.TextColor3 = col; e.lbl.TextSize = S["EspTextSize"] or 13 elseif e.bb then e.bb:Destroy(); e.bb = nil; e.lbl = nil end
				local sp, onS = Cam:WorldToViewportPoint(r.Position); local tp = Cam:WorldToViewportPoint(r.Position + Vector3.new(0, 2.8, 0)); local bp = Cam:WorldToViewportPoint(r.Position - Vector3.new(0, 3.2, 0))
				if S["EspBox"] and onS then if not e.box then e.box = N("Frame", { BackgroundTransparency = 1, ZIndex = 2 }, OverlayLayer, nil, col) end; local bh = math.max(12, math.abs(bp.Y - tp.Y)); local bw = bh * 0.62; e.box.Visible = true; e.box.Size = UDim2.new(0, bw, 0, bh); e.box.Position = UDim2.new(0, sp.X - bw * 0.5, 0, tp.Y) elseif e.box then e.box.Visible = false end
				if S["EspTracers"] and onS then if not e.line then e.line = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 2 }, OverlayLayer) end; local tgt = Vector2.new(sp.X, bp.Y); local df = tgt - orig; local md = (orig + tgt) * 0.5; e.line.Visible = true; e.line.BackgroundColor3 = col; e.line.Size = UDim2.new(0, df.Magnitude, 0, 1.5); e.line.Position = UDim2.new(0, md.X, 0, md.Y); e.line.Rotation = math.deg(math.atan2(df.Y, df.X)) elseif e.line then e.line.Visible = false end
			else RemoveEspEntry(plr) end
		end
	end
end
App.Conns.PlrRem = Players.PlayerRemoving:Connect(RemoveEspEntry); App.Conns.Esp = RunService.RenderStepped:Connect(UpdateEsp)
do
	local ed = Drop(P2, "ESP", "Player highlights, nametags, distance, boxes & tracers")
	Toggle(ed, "EspHighlight", "Player Highlight", nil, UpdateEsp, true); Toggle(ed, "EspNames", "Nametags", nil, UpdateEsp, true); Toggle(ed, "EspDist", "Distance", nil, UpdateEsp, true); Toggle(ed, "EspBox", "Box ESP", nil, UpdateEsp, true); Toggle(ed, "EspTracers", "Tracer Lines", nil, UpdateEsp, true); Slider(ed, "EspTextSize", "Nametag Text Size", 10, 24, 13, UpdateEsp)
	local defFov = Cam.FieldOfView; Slider(P2, "CamFov", "Camera FOV", 70, 120, math.floor(defFov), function(v) Cam.FieldOfView = v end, true)
	local ch = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 20, 0, 20), BackgroundTransparency = 1, Visible = false, ZIndex = 3 }, Gui)
	N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 16, 0, 2), BackgroundColor3 = C.Acc, BorderSizePixel = 0 }, ch); N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 2, 0, 16), BackgroundColor3 = C.Acc, BorderSizePixel = 0 }, ch)
	Toggle(P2, "Crosshair", "Cyber Crosshair", "Displays a center-screen aiming reticle", function(on) ch.Visible = on; for _, l in ipairs(ch:GetChildren()) do l.BackgroundColor3 = C.Acc end end)
	table.insert(App.ExtraCleanup, function() Cam.FieldOfView = defFov; ch:Destroy() end)
end

-- World Tab: Gravity, Time, Waypoints & Player TP/Spectate
do
local defG, defT = workspace.Gravity, Lighting.ClockTime
Slider(P_World, "WorldGravity", "Workspace Gravity", 20, 300, math.floor(defG), function(v) workspace.Gravity = v end, true)
Slider(P_World, "WorldTime", "Time of Day", 0, 24, math.floor(defT), function(v) Lighting.ClockTime = v end, true)
local wps, specP = {}, nil
local wc = N("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Side }, P_World, 9, C.Brd)
local wi = N("TextBox", { Size = UDim2.new(0.68, -10, 0, 28), Position = UDim2.new(0, 8, 0.5, -14), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "Waypoint name...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, wc, 7)
N("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, wi)
local ws = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 28), Position = UDim2.new(0.68, 2, 0.5, -14), BackgroundColor3 = C.Wht, Text = "SAVE POS", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, wc, 7)
local wl, rWl = Drop(P_World, "Waypoints", "Teleport to saved map locations")
local function RefWp()
for _, c in ipairs(wl:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
for nm, cf in pairs(wps) do
local r = N("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = C.Btn }, wl, 7)
N("TextLabel", { Size = UDim2.new(1, -86, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = nm, TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, r)
local tb = N("TextButton", { Size = UDim2.new(0, 46, 0, 22), Position = UDim2.new(1, -78, 0.5, -11), BackgroundColor3 = C.Side, Text = "TP", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, r, 5)
local db = N("TextButton", { Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -28, 0.5, -11), BackgroundColor3 = C.Side, Text = "×", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, r, 5)
tb.MouseButton1Click:Connect(function() local rt = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if rt then rt.CFrame = cf end end)
db.MouseButton1Click:Connect(function() wps[nm] = nil; RefWp() end)
end; rWl()
end
ws.MouseButton1Click:Connect(function() local rt = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); local nm = wi.Text:match("^%s*(.-)%s*$"); if rt and nm ~= "" then wps[nm] = rt.CFrame; wi.Text = ""; RefWp() end end)
local pl, rPl = Drop(P_World, "Server Players", "Teleport to or Spectate players")
local function StopSp() specP = nil; local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if h then Cam.CameraSubject = h end end
local function RefPl()
for _, c in ipairs(pl:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then
local r = N("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Btn }, pl, 7)
N("TextLabel", { Size = UDim2.new(1, -112, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = p.DisplayName, TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, r)
local tb = N("TextButton", { Size = UDim2.new(0, 42, 0, 22), Position = UDim2.new(1, -106, 0.5, -11), BackgroundColor3 = C.Side, Text = "TP", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, r, 5)
local sb = N("TextButton", { Size = UDim2.new(0, 56, 0, 22), Position = UDim2.new(1, -60, 0.5, -11), BackgroundColor3 = specP == p and C.Wht or C.Side, Text = specP == p and "Stop" or "Spec", TextColor3 = specP == p and C.Drk or C.Mut, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, r, 5)
tb.MouseButton1Click:Connect(function() local mr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); local tr = p.Character and p.Character:FindFirstChild("HumanoidRootPart"); if mr and tr then mr.CFrame = tr.CFrame * CFrame.new(0, 0, 3) end end)
sb.MouseButton1Click:Connect(function() if specP == p then StopSp() else local th = p.Character and p.Character:FindFirstChildOfClass("Humanoid"); if th then specP = p; Cam.CameraSubject = th end end; RefPl() end)
end end; rPl()
end
App.Conns.PJ = Players.PlayerAdded:Connect(RefPl); App.Conns.PL = Players.PlayerRemoving:Connect(function(p) if specP == p then StopSp() end; task.defer(RefPl) end); RefPl()
table.insert(App.ExtraCleanup, function() StopSp(); workspace.Gravity = defG; Lighting.ClockTime = defT end)
end

### Box 5 of 5: Settings Tab (Clear Auto-Load, 2-Step Delete, Themes, Keybind), Animations & Boot
```lua
SectionLabel(P3, "Performance")
local FLbl
do
	local fc = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Side }, P3, 9, C.Brd)
	N("TextLabel", { Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "Current Frame Rate", TextColor3 = C.Mut, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, fc)
	FLbl = N("TextLabel", { Size = UDim2.new(0.4, -12, 1, 0), Position = UDim2.new(0.6, 0, 0, 0), BackgroundTransparency = 1, Text = "60 FPS", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right }, fc)
end
local function SetFpsBoost(on)
	if on == App.FpsOn then return end; App.FpsOn = on; local s = App.SavedFps
	if on then
		App.SavedFps = { GS = Lighting.GlobalShadows, FE = Lighting.FogEnd, FS = Lighting.FogStart, Q = settings().Rendering.QualityLevel, A = {}, F = {}, M = {}, R = {}, S = {}, P = {} }; s = App.SavedFps
		Lighting.GlobalShadows, Lighting.FogEnd, Lighting.FogStart = false, 9e9, 9e9; pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
		for _, c in ipairs(Lighting:GetDescendants()) do if c:IsA("Atmosphere") then s.A[c] = c.Density; c.Density = 0 elseif (c:IsA("BloomEffect") or c:IsA("BlurEffect") or c:IsA("DepthOfFieldEffect") or c:IsA("SunRaysEffect")) and c.Enabled then s.F[c] = true; c.Enabled = false end end
		for _, o in ipairs(workspace:GetDescendants()) do if o:IsA("BasePart") then if o.Material ~= Enum.Material.SmoothPlastic then s.M[o] = o.Material; o.Material = Enum.Material.SmoothPlastic end; if o.Reflectance ~= 0 then s.R[o] = o.Reflectance; o.Reflectance = 0 end; if o.CastShadow then s.S[o] = true; o.CastShadow = false end elseif (o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Fire") or o:IsA("Smoke") or o:IsA("Sparkles")) and o.Enabled then s.P[o] = true; o.Enabled = false end end
	else
		if not App.FbOn then Lighting.GlobalShadows = s.GS end; Lighting.FogEnd, Lighting.FogStart = s.FE, s.FS; pcall(function() settings().Rendering.QualityLevel = s.Q end)
		for k, v in pairs(s.A or {}) do if k.Parent then k.Density = v end end; for k in pairs(s.F or {}) do if k.Parent then k.Enabled = true end end; for k, v in pairs(s.M or {}) do if k.Parent then k.Material = v end end; for k, v in pairs(s.R or {}) do if k.Parent then k.Reflectance = v end end; for k in pairs(s.S or {}) do if k.Parent then k.CastShadow = true end end; for k in pairs(s.P or {}) do if k.Parent then k.Enabled = true end end
	end
end
Toggle(P3, "FpsBoost", "FPS Boost", "Smooth parts, removes particles, fog & shadows", SetFpsBoost)

SectionLabel(P3, "Config Manager")
local function PersistConfigs() pcall(function() if makefolder and isfolder and not isfolder("EclipseConfigs") then makefolder("EclipseConfigs") end; if writefile then writefile("EclipseConfigs/saves.json", HttpService:JSONEncode(App.SaveData)) end end) end
pcall(function() if isfile and readfile and isfile("EclipseConfigs/saves.json") then local d = HttpService:JSONDecode(readfile("EclipseConfigs/saves.json")); if type(d) == "table" and type(d.Configs) == "table" then App.SaveData = d end end end)
local function ApplyConfig(name) local cfg = App.SaveData.Configs[name]; if not cfg then return false end; for id, ctrl in pairs(App.Controls) do if cfg[id] ~= nil then ctrl.Set(cfg[id]) else ctrl.Set(ctrl.Default) end end; return true end

local AutoStatus
do
	local sc = N("Frame", { Size = UDim2.new(1, 0, 0, 76), BackgroundColor3 = C.Side }, P3, 9, C.Brd)
	local ci = N("TextBox", { Size = UDim2.new(0.68, -10, 0, 30), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "Config name...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, sc, 7)
	N("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, ci)
	local cb = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 30), Position = UDim2.new(0.68, 2, 0, 8), BackgroundColor3 = C.Wht, Text = "CREATE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, sc, 7)
	local ap = N("Frame", { Size = UDim2.new(1, -16, 0, 24), Position = UDim2.new(0, 8, 0, 44), BackgroundColor3 = C.Btn }, sc, 6)
	AutoStatus = N("TextLabel", { Size = UDim2.new(1, -84, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1, Text = App.SaveData.AutoLoad and ("Auto-Load: " .. App.SaveData.AutoLoad) or "Auto-Load: None", TextColor3 = App.SaveData.AutoLoad and C.Acc or C.Mut, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, ap)
	local clrAuto = N("TextButton", { Size = UDim2.new(0, 68, 0, 18), Position = UDim2.new(1, -72, 0.5, -9), BackgroundColor3 = C.Side, Text = "Clear Auto", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false }, ap, 5)
	local ll, rLd, lSub = Drop(P3, "Saved Profiles", "Empty • Save a profile above")

	local function RefreshCfg()
		for _, ch in ipairs(ll:GetChildren()) do if ch:IsA("Frame") or ch:IsA("TextLabel") then ch:Destroy() end end
		local names = {}; for k in pairs(App.SaveData.Configs) do table.insert(names, k) end; table.sort(names)
		AutoStatus.Text = App.SaveData.AutoLoad and ("Auto-Load: " .. App.SaveData.AutoLoad) or "Auto-Load: None"; AutoStatus.TextColor3 = App.SaveData.AutoLoad and C.Acc or C.Mut
		lSub.Text = #names > 0 and (#names .. " saved profile(s)") or "Empty • Save a profile above"
		if #names == 0 then N("TextLabel", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "No saved profiles yet.", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 11 }, ll)
		else
			for _, name in ipairs(names) do
				local isA = (App.SaveData.AutoLoad == name); local armed = false
				local r = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn }, ll, 7)
				if isA then N("UIStroke", { Color = C.Acc, Thickness = 1 }, r) end
				N("TextLabel", { Size = UDim2.new(1, -152, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = (isA and "★ " or "") .. name, TextColor3 = isA and C.Acc or C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, r)
				local lb = N("TextButton", { Size = UDim2.new(0, 44, 0, 24), Position = UDim2.new(1, -144, 0.5, -12), BackgroundColor3 = C.Side, Text = "Load", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, r, 6)
				local ab = N("TextButton", { Size = UDim2.new(0, 52, 0, 24), Position = UDim2.new(1, -96, 0.5, -12), BackgroundColor3 = isA and C.Wht or C.Side, Text = isA and "Auto ✓" or "Auto", TextColor3 = isA and C.Drk or C.Mut, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, r, 6)
				local db = N("TextButton", { Size = UDim2.new(0, 34, 0, 24), Position = UDim2.new(1, -40, 0.5, -12), BackgroundColor3 = C.Side, Text = "×", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, r, 6)
				lb.MouseButton1Click:Connect(function() ApplyConfig(name); AutoStatus.Text = "Loaded: " .. name; AutoStatus.TextColor3 = C.Suc; Notify("Eclipse", "Loaded " .. name, 2) end)
				ab.MouseButton1Click:Connect(function() App.SaveData.AutoLoad = isA and nil or name; PersistConfigs(); RefreshCfg() end)
				db.MouseButton1Click:Connect(function()
					if not armed then armed = true; db.Text = "Sure?"; Tw(db, TI.H, { BackgroundColor3 = C.Dng, TextColor3 = C.Wht }); task.delay(3, function() if armed and db.Parent then armed = false; db.Text = "×"; Tw(db, TI.H, { BackgroundColor3 = C.Side, TextColor3 = C.Dng }) end end)
					else App.SaveData.Configs[name] = nil; if App.SaveData.AutoLoad == name then App.SaveData.AutoLoad = nil end; PersistConfigs(); RefreshCfg() end
				end)
			end
		end; rLd()
	end
	clrAuto.MouseButton1Click:Connect(function() App.SaveData.AutoLoad = nil; PersistConfigs(); RefreshCfg(); Notify("Eclipse", "Auto-Load cleared!", 2) end)
	cb.MouseButton1Click:Connect(function() local nm = ci.Text:match("^%s*(.-)%s*$"); if nm == "" then return end; local sn = {}; for k, v in pairs(App.State) do sn[k] = v end; App.SaveData.Configs[nm] = sn; PersistConfigs(); ci.Text = ""; RefreshCfg(); AutoStatus.Text = "Saved: " .. nm; AutoStatus.TextColor3 = C.Suc end)
	RefreshCfg()
end

SectionLabel(P3, "Theme & Keybind")
do
	local td = Drop(P3, "Theme Color", "Switch Eclipse accent color")
	for _, th in ipairs({ { "Sky Blue", Color3.fromRGB(56, 189, 248) }, { "Cyber Purple", Color3.fromRGB(168, 85, 247) }, { "Matrix Green", Color3.fromRGB(34, 197, 94) }, { "Crimson", Color3.fromRGB(244, 63, 94) }, { "Gold", Color3.fromRGB(250, 204, 21) } }) do
		local b = N("TextButton", { Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.Btn, Text = "   " .. th[1], TextColor3 = th[2], Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, td, 7)
		b.MouseButton1Click:Connect(function()
			local old = C.Acc; C.Acc = th[2]; BrandTitle.TextColor3 = th[2]; BrandVer.TextColor3 = th[2]; Pill.TextColor3 = th[2]
			local ps = Pill:FindFirstChildOfClass("UIStroke"); if ps then ps.Color = th[2] end
			for _, t in ipairs(App.Tabs) do if t.I then t.I.BackgroundColor3 = th[2] end end
			for _, d in ipairs(Gui:GetDescendants()) do if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.TextColor3 == old then d.TextColor3 = th[2] elseif d:IsA("UIStroke") and d.Color == old then d.Color = th[2] end end
		end)
	end
	local tKey, listen = Enum.KeyCode.RightShift, false
	local kc = N("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Btn }, P3, 9)
N("TextLabel", { Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "Toggle Menu Key", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, kc)
local kb = N("TextButton", { Size = UDim2.new(0.4, -18, 0, 24), Position = UDim2.new(0.6, 6, 0.5, -12), BackgroundColor3 = C.Side, Text = tKey.Name, TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, kc, 6)
kb.MouseButton1Click:Connect(function() listen = true; kb.Text = "Press key..."; kb.TextColor3 = C.Wht end)
App.Conns.Key = UIS.InputBegan:Connect(function(i, gp)
if listen and i.UserInputType == Enum.UserInputType.Keyboard then listen = false; tKey = i.KeyCode; kb.Text = tKey.Name; kb.TextColor3 = C.Acc; return end
if not gp and i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode == tKey then Main.Visible = not Main.Visible; Pill.Visible = not Main.Visible; MScale.Scale = 1; PScale.Scale = 1; Main.BackgroundTransparency = 0 end
end)
end
SectionLabel(P3, "Actions")
local UnloadBtn
do
local rr = N("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, P3)
local rp = N("TextButton", { Size = UDim2.new(0.33, -3, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = C.Btn, Text = "Reset Player", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, rr, 8, C.Acc)
local ra = N("TextButton", { Size = UDim2.new(0.33, -3, 1, 0), Position = UDim2.new(0.335, 0, 0, 0), BackgroundColor3 = C.Btn, Text = "Reset All", TextColor3 = C.Txt, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, rr, 8, C.Brd)
local rj = N("TextButton", { Size = UDim2.new(0.33, -3, 1, 0), Position = UDim2.new(0.67, 0, 0, 0), BackgroundColor3 = C.Btn, Text = "Rejoin", TextColor3 = C.Acc, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false }, rr, 8, C.Brd)
rp.MouseButton1Click:Connect(function() local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if h then h.Health = 0 else LP:LoadCharacter() end end)
ra.MouseButton1Click:Connect(function() for _, c in pairs(App.Controls) do c.Set(c.Default) end; ClearAllEsp() end)
rj.MouseButton1Click:Connect(function() pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end) end)
UnloadBtn = N("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Btn, Text = "Unload Eclipse", TextColor3 = C.Dng, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, P3, 8, C.Dng)
end
do local fc, lt = 0, os.clock(); App.Conns.Fps = RunService.RenderStepped:Connect(function() fc += 1; local n = os.clock(); if n - lt >= 0.5 then local fps = math.floor(fc / (n - lt) + 0.5); FLbl.Text = fps .. " FPS"; FLbl.TextColor3 = fps >= 50 and C.Suc or (fps >= 30 and C.Acc or C.Dng); fc, lt = 0, n end end) end
local function Enter()
App.Anim, Pill.Visible, Main.Visible = true, false, true; Main.Position = UDim2.new(App.Pos.X.Scale, App.Pos.X.Offset, App.Pos.Y.Scale, App.Pos.Y.Offset + 18); MScale.Scale, Main.BackgroundTransparency, MStroke.Transparency = 0.85, 0.35, 0.5
Tw(Main, TI.E, { Position = App.Pos, BackgroundTransparency = 0 }); Tw(MStroke, TI.E, { Transparency = 0 }); local s = Tw(MScale, TI.S, { Scale = 1 })
for i, t in ipairs(App.Tabs) do t.B.Position, t.B.TextTransparency, t.B.BackgroundTransparency = UDim2.new(0, -14, 0, 0), 1, 1; task.delay((i - 1) * 0.04, function() if t.B.Parent then Tw(t.B, TI.G, { Position = UDim2.new(), TextTransparency = 0, BackgroundTransparency = 0 }) end end) end
s.Completed:Connect(function() App.Anim = false end)
end
local function Unload()
if App.Anim then return end; App.Anim = true
for _, c in pairs(App.Conns) do c:Disconnect() end; for _, fn in ipairs(App.ExtraCleanup) do pcall(fn) end
if App.FbOn then SetFullbright(false) end; if App.FpsOn then SetFpsBoost(false) end; SetNoclip(false); ClearAllEsp()
for _, ctrl in pairs(App.Controls) do ctrl.Set(ctrl.Default) end
Tw(Main, TI.X, { Position = UDim2.new(Main.Position.X.Scale, Main.Position.X.Offset, Main.Position.Y.Scale, Main.Position.Y.Offset + 22), BackgroundTransparency = 1 }); Tw(MStroke, TI.X, { Transparency = 1 }); Tw(MScale, TI.X, { Scale = 0.78 }).Completed:Connect(function() Gui:Destroy() end)
end
MinBtn.MouseButton1Click:Connect(function() if App.Anim then return end; App.Anim, App.Pos = true, Main.Position; Tw(Main, TI.X, { Position = UDim2.new(App.Pos.X.Scale, App.Pos.X.Offset, App.Pos.Y.Scale, App.Pos.Y.Offset + 14), BackgroundTransparency = 0.6 }); Tw(MStroke, TI.X, { Transparency = 1 }); Tw(MScale, TI.X, { Scale = 0.82 }).Completed:Connect(function() Main.Visible, Main.Position, Pill.Visible = false, App.Pos, true; PScale.Scale, Pill.BackgroundTransparency, Pill.TextTransparency = 0.5, 0.4, 0.4; Tw(Pill, TI.E, { BackgroundTransparency = 0, TextTransparency = 0 }); Tw(PScale, TI.S, { Scale = 1 }).Completed:Connect(function() App.Anim = false end) end) end)
Pill.MouseButton1Click:Connect(function() if App.Anim then return end; App.Anim = true; Tw(Pill, TI.X, { BackgroundTransparency = 1, TextTransparency = 1 }); Tw(PScale, TI.X, { Scale = 0.4 }).Completed:Connect(Enter) end)
CloseBtn.MouseButton1Click:Connect(Unload); UnloadBtn.MouseButton1Click:Connect(Unload)
local function Drag(o, isM)
local d, st, ps
o.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d, st, ps = true, i.Position, o.Position; i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then d = false; if isM then App.Pos = o.Position end end end) end end)
UIS.InputChanged:Connect(function(i) if d and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local dl = i.Position - st; o.Position = UDim2.new(ps.X.Scale, ps.X.Offset + dl.X, ps.Y.Scale, ps.Y.Offset + dl.Y); if isM then App.Pos = o.Position end end end)
end
Drag(Main, true); Drag(Pill, false)
local autoLoaded = App.SaveData.AutoLoad and ApplyConfig(App.SaveData.AutoLoad) and App.SaveData.AutoLoad or nil
Enter()
task.delay(0.35, function() PlaySound(4590657391, 0.5); Notify("Eclipse", autoLoaded and ("Loaded successfully! (Auto: " .. autoLoaded .. ")") or "Loaded successfully!", 3) end)