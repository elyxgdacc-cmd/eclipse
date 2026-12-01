local Players, TweenService, UIS, StarterGui, SoundService = game:GetService("Players"), game:GetService("TweenService"), game:GetService("UserInputService"), game:GetService("StarterGui"), game:GetService("SoundService")
local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")
if PG:FindFirstChild("EclipseUI") then PG.EclipseUI:Destroy() end

local App = {
	Anim = false,
	Pos = UDim2.new(0.5, 0, 0.5, 0),
	State = {},
	Controls = {},
	Tabs = {},
	Conns = {},
	ExtraCleanup = {},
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

Notify("Eclipse", "Loading script...", 2)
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
local Pill = N("TextButton", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.06, 0, 0.14, 0), Size = UDim2.new(0, 92, 0, 34), BackgroundColor3 = C.Side, Text = "ECLIPSE", TextColor3 = C.Acc, TextSize = 12, Font = Enum.Font.GothamBold, AutoButtonColor = false, Visible = false, ZIndex = 10 }, Gui, UDim.new(1, 0), C.Acc)
local PScale = N("UIScale", { Scale = 0 }, Pill)
local Main = N("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = App.Pos, Size = UDim2.new(0, 480, 0, 320), BackgroundColor3 = C.Main, ClipsDescendants = true, Active = true, ZIndex = 5 }, Gui, 14)
local MScale, MStroke = N("UIScale", { Scale = 0.85 }, Main), N("UIStroke", { Color = C.Brd, Thickness = 1.5 }, Main)

local Side = N("Frame", { Size = UDim2.new(0, 128, 1, 0), BackgroundColor3 = C.Side, BorderSizePixel = 0 }, Main, 14)
N("Frame", { Size = UDim2.new(0, 14, 1, 0), Position = UDim2.new(1, -14, 0, 0), BackgroundColor3 = C.Side, BorderSizePixel = 0 }, Side)
N("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, 0, 0, 0), BackgroundColor3 = C.Brd, BorderSizePixel = 0 }, Side)

local TabList = N("Frame", { Position = UDim2.new(0, 10, 0, 12), Size = UDim2.new(1, -20, 1, -24), BackgroundTransparency = 1 }, Side)
N("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, TabList)

local BrandHdr = N("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = -10 }, TabList)
N("TextLabel", { Size = UDim2.new(1, -8, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, Text = "ECLIPSE", TextColor3 = C.Acc, Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left }, BrandHdr)

local Area = N("Frame", { Position = UDim2.new(0, 140, 0, 44), Size = UDim2.new(1, -152, 1, -56), BackgroundTransparency = 1 }, Main)
local Ctrls = N("Frame", { Position = UDim2.new(1, -72, 0, 10), Size = UDim2.new(0, 60, 0, 26), BackgroundTransparency = 1, ZIndex = 6 }, Main)
N("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 6) }, Ctrls)

local function WinBtn(s, bg, fg)
	local b = N("TextButton", { Size = UDim2.new(0, 26, 0, 26), BackgroundColor3 = C.Btn, Text = s, TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false, ZIndex = 6 }, Ctrls, 7)
	b.MouseEnter:Connect(function() Tw(b, TI.H, { BackgroundColor3 = bg, TextColor3 = fg }) end)
	b.MouseLeave:Connect(function() Tw(b, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)
	return b
end
local MinBtn, CloseBtn = WinBtn("–", C.Hov, C.Txt), WinBtn("×", C.Dng, C.Wht)
local function Page()
	local p = N("ScrollingFrame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, ScrollBarThickness = 3, ScrollBarImageColor3 = C.Brd, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0 }, Area)
	N("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, p)
	N("UIPadding", { PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6) }, p)
	return p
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

local P_Exec = Page()
Tab("Executor", P_Exec)()

do
	local card = N("Frame", { Size = UDim2.new(1, 0, 0, 238), BackgroundColor3 = C.Side }, P_Exec, 9, C.Brd)
	local box = N("TextBox", { Size = UDim2.new(1, -16, 0, 168), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = C.Btn, Text = "", PlaceholderText = "-- Paste Luau script here...", TextColor3 = C.Txt, PlaceholderColor3 = C.Mut, Font = Enum.Font.Code, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, MultiLine = true, ClearTextOnFocus = false, ClipsDescendants = true }, card, 7)
	N("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, box)
	local st = N("TextLabel", { Size = UDim2.new(1, -16, 0, 14), Position = UDim2.new(0, 10, 0, 182), BackgroundTransparency = 1, Text = "Ready", TextColor3 = C.Mut, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, card)
	local runB = N("TextButton", { Size = UDim2.new(0.68, -10, 0, 28), Position = UDim2.new(0, 8, 0, 200), BackgroundColor3 = C.Wht, Text = "EXECUTE", TextColor3 = C.Drk, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, card, 7)
	local clrB = N("TextButton", { Size = UDim2.new(0.32, -10, 0, 28), Position = UDim2.new(0.68, 2, 0, 200), BackgroundColor3 = C.Btn, Text = "CLEAR", TextColor3 = C.Mut, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, card, 7)

	runB.MouseEnter:Connect(function() Tw(runB, TI.H, { BackgroundColor3 = C.Acc }) end); runB.MouseLeave:Connect(function() Tw(runB, TI.H, { BackgroundColor3 = C.Wht }) end)
	clrB.MouseEnter:Connect(function() Tw(clrB, TI.H, { BackgroundColor3 = C.Hov, TextColor3 = C.Txt }) end); clrB.MouseLeave:Connect(function() Tw(clrB, TI.H, { BackgroundColor3 = C.Btn, TextColor3 = C.Mut }) end)

	clrB.MouseButton1Click:Connect(function() box.Text = ""; st.Text = "Cleared"; st.TextColor3 = C.Mut end)
	runB.MouseButton1Click:Connect(function()
		if box.Text == "" then return end
		local fn, err = loadstring(box.Text)
		if not fn then st.Text = "Syntax Error: " .. tostring(err); st.TextColor3 = C.Dng; PlaySound(550209561, 0.4); return end
		local ok, rErr = pcall(fn)
		st.Text = ok and "Executed successfully" or ("Runtime Error: " .. tostring(rErr))
		st.TextColor3 = ok and C.Suc or C.Dng
		if ok then PlaySound(4590657391, 0.45); Notify("Eclipse", "Executed successfully!", 2) else PlaySound(550209561, 0.4) end
	end)
end

local function Enter()
	App.Anim, Pill.Visible, Main.Visible = true, false, true
	Main.Position = UDim2.new(App.Pos.X.Scale, App.Pos.X.Offset, App.Pos.Y.Scale, App.Pos.Y.Offset + 18)
	MScale.Scale, Main.BackgroundTransparency, MStroke.Transparency = 0.85, 0.35, 0.5
	Tw(Main, TI.E, { Position = App.Pos, BackgroundTransparency = 0 }); Tw(MStroke, TI.E, { Transparency = 0 })
	local s = Tw(MScale, TI.S, { Scale = 1 })
	for i, t in ipairs(App.Tabs) do t.B.Position, t.B.TextTransparency, t.B.BackgroundTransparency = UDim2.new(0, -14, 0, 0), 1, 1; task.delay((i - 1) * 0.04, function() if t.B.Parent then Tw(t.B, TI.G, { Position = UDim2.new(), TextTransparency = 0, BackgroundTransparency = 0 }) end end) end
	s.Completed:Connect(function() App.Anim = false end)
end

local function Unload()
	if App.Anim then return end; App.Anim = true
	for _, c in pairs(App.Conns) do c:Disconnect() end
	for _, fn in ipairs(App.ExtraCleanup) do pcall(fn) end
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
CloseBtn.MouseButton1Click:Connect(Unload)

local function Drag(o, isM)
	local d, st, ps
	o.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d, st, ps = true, i.Position, o.Position; i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then d = false; if isM then App.Pos = o.Position end end end) end end)
	UIS.InputChanged:Connect(function(i) if d and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local dl = i.Position - st; o.Position = UDim2.new(ps.X.Scale, ps.X.Offset + dl.X, ps.Y.Scale, ps.Y.Offset + dl.Y); if isM then App.Pos = o.Position end end end)
end
Drag(Main, true); Drag(Pill, false)

local Panel = {
	Gui = Gui, Main = Main, Pill = Pill, Pages = { Executor = P_Exec },
	Colors = C, State = App.State, Controls = App.Controls, Conns = App.Conns,
	New = N, Tween = Tw, Notify = Notify, Sound = PlaySound,
	AddTab = function(name)
		local p = Page(); Tab(name, p); p.Visible = false
		local last = App.Tabs[#App.Tabs]
		if last and last.B then last.B.Position = UDim2.new(); last.B.TextTransparency = 0; last.B.BackgroundTransparency = 0 end
		return p
	end,
	OnUnload = function(fn) table.insert(App.ExtraCleanup, fn) end
}

Enter()
task.delay(0.35, function() PlaySound(4590657391, 0.5); Notify("Eclipse", "Loaded successfully!", 3) end)

-- =============================================================================
-- PASTE NEW TABS & FEATURES BELOW THIS LINE
-- =============================================================================
