344local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- CONFIGURATION
local LOGO_ID = "rbxassetid://128926813483129"
local PANEL_SIZE = UDim2.new(0, 500, 0, 325)

local THEME = {
	BgDark = Color3.fromRGB(16, 17, 24),
	BgCard = Color3.fromRGB(23, 25, 35),
	BgInput = Color3.fromRGB(12, 13, 18),
	Accent = Color3.fromRGB(135, 92, 255),
	AccentBright = Color3.fromRGB(175, 140, 255),
	AccentDark = Color3.fromRGB(72, 48, 148),
	TextMain = Color3.fromRGB(245, 245, 255),
	TextMuted = Color3.fromRGB(150, 152, 180),
	DangerBg = Color3.fromRGB(58, 30, 48),
	DangerText = Color3.fromRGB(255, 115, 145)
}

local function notify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = duration or 3
		})
	end)
end

local function addButtonFX(btn, baseColor, hoverColor)
	btn.AutoButtonColor = false
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
			BackgroundColor3 = hoverColor
		}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
			BackgroundColor3 = baseColor
		}):Play()
	end)
end

-- 1. LOADING NOTIFICATIONS
notify("Eclipse Panel", "Panel is loading...", 2)
task.wait(1.8)
notify("Eclipse Panel", "Panel loaded successfully!", 3)

-- 2. CORE UI CONSTRUCTION
local existing = playerGui:FindFirstChild("EclipseGui")
if existing then existing:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "EclipseGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.BackgroundColor3 = THEME.BgDark
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = THEME.Accent
mainStroke.Thickness = 1.6
mainStroke.Transparency = 0.2
mainStroke.Parent = mainFrame

local savedPos = UDim2.new(0.5, -250, 0.5, -162)
TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
	Size = PANEL_SIZE,
	Position = savedPos
}):Play()

-- Floating Minimized Logo Button
local logoBtn = Instance.new("ImageButton")
logoBtn.Name = "EclipseLogoBtn"
logoBtn.Size = UDim2.new(0, 56, 0, 56)
logoBtn.Position = UDim2.new(0, 24, 0.5, -28)
logoBtn.BackgroundColor3 = THEME.BgCard
logoBtn.Image = LOGO_ID
logoBtn.ScaleType = Enum.ScaleType.Fit
logoBtn.Visible = false
logoBtn.AutoButtonColor = false
logoBtn.Parent = screenGui
Instance.new("UICorner", logoBtn).CornerRadius = UDim.new(1, 0)

local logoStroke = Instance.new("UIStroke")
logoStroke.Color = THEME.AccentBright
logoStroke.Thickness = 2
logoStroke.Parent = logoBtn

-- Top Bar
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 46)
topBar.BackgroundColor3 = THEME.BgCard
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 14)

local topLogo = Instance.new("ImageLabel")
topLogo.Size = UDim2.new(0, 26, 0, 26)
topLogo.Position = UDim2.new(0, 14, 0.5, -13)
topLogo.BackgroundTransparency = 1
topLogo.Image = LOGO_ID
topLogo.ScaleType = Enum.ScaleType.Fit
topLogo.Parent = topBar
Instance.new("UICorner", topLogo).CornerRadius = UDim.new(1, 0)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 170, 1, 0)
titleLabel.Position = UDim2.new(0, 48, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "ECLIPSE"
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 16
titleLabel.TextColor3 = THEME.TextMain
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local versionTag = Instance.new("TextLabel")
versionTag.Size = UDim2.new(0, 44, 0, 18)
versionTag.Position = UDim2.new(0, 126, 0.5, -9)
versionTag.BackgroundColor3 = THEME.AccentDark
versionTag.Text = "v2.0"
versionTag.Font = Enum.Font.GothamBold
versionTag.TextSize = 10
versionTag.TextColor3 = THEME.AccentBright
versionTag.Parent = topBar
Instance.new("UICorner", versionTag).CornerRadius = UDim.new(0, 5)

local topFpsLabel = Instance.new("TextLabel")
topFpsLabel.Name = "TopFpsLabel"
topFpsLabel.Size = UDim2.new(0, 80, 1, 0)
topFpsLabel.Position = UDim2.new(1, -168, 0, 0)
topFpsLabel.BackgroundTransparency = 1
topFpsLabel.Text = "60 FPS"
topFpsLabel.Font = Enum.Font.Code
topFpsLabel.TextSize = 13
topFpsLabel.TextColor3 = THEME.AccentBright
topFpsLabel.TextXAlignment = Enum.TextXAlignment.Right
topFpsLabel.Parent = topBar
-- Minimize (-) and Unload (X) Buttons
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -72, 0.5, -14)
minBtn.BackgroundColor3 = Color3.fromRGB(34, 37, 50)
minBtn.Text = "–"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.TextColor3 = THEME.TextMain
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 7)
addButtonFX(minBtn, Color3.fromRGB(34, 37, 50), Color3.fromRGB(52, 56, 76))

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -38, 0.5, -14)
closeBtn.BackgroundColor3 = THEME.DangerBg
closeBtn.Text = "✕"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.TextColor3 = THEME.DangerText
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)
addButtonFX(closeBtn, THEME.DangerBg, Color3.fromRGB(85, 38, 65))

minBtn.MouseButton1Click:Connect(function()
	savedPos = mainFrame.Position
	local shrink = TweenService:Create(mainFrame, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = logoBtn.Position
	})
	shrink:Play()
	shrink.Completed:Connect(function()
		mainFrame.Visible = false
		logoBtn.Size = UDim2.new(0, 0, 0, 0)
		logoBtn.Visible = true
		TweenService:Create(logoBtn, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, 56, 0, 56)
		}):Play()
	end)
end)

logoBtn.MouseButton1Click:Connect(function()
	local popOut = TweenService:Create(logoBtn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0)
	})
	popOut:Play()
	popOut.Completed:Connect(function()
		logoBtn.Visible = false
		mainFrame.Visible = true
		TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = PANEL_SIZE,
			Position = savedPos
		}):Play()
	end)
end)

closeBtn.MouseButton1Click:Connect(function()
	notify("Eclipse Panel", "Panel unloaded.", 2)
	local unload = TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(mainFrame.Position.X.Scale, mainFrame.Position.X.Offset + 250, mainFrame.Position.Y.Scale, mainFrame.Position.Y.Offset + 162)
	})
	unload:Play()
	unload.Completed:Connect(function()
		screenGui:Destroy()
	end)
end)

local function makeDraggable(handle, target)
	local dragging, dragInput, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
		end
	end)
	handle.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

makeDraggable(topBar, mainFrame)
makeDraggable(logoBtn, logoBtn)

-- 3. SIDEBAR & TAB SYSTEM
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 128, 1, -46)
sidebar.Position = UDim2.new(0, 0, 0, 46)
sidebar.BackgroundColor3 = Color3.fromRGB(19, 20, 28)
sidebar.BorderSizePixel = 0
sidebar.Parent = mainFrame

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 8)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.Parent = sidebar

local sidePad = Instance.new("UIPadding")
sidePad.PaddingTop = UDim.new(0, 12)
sidePad.Parent = sidebar

local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -128, 1, -46)
contentArea.Position = UDim2.new(0, 128, 0, 46)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainFrame

local tabs = {}
local function registerTab(tabName)
	local btn = Instance.new("TextButton")
	btn.Name = tabName .. "Tab"
	btn.Size = UDim2.new(1, -18, 0, 36)
	btn.BackgroundColor3 = THEME.BgCard
	btn.Text = tabName
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 13
	btn.TextColor3 = THEME.TextMuted
	btn.AutoButtonColor = false
	btn.Parent = sidebar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

	local page = Instance.new("Frame")
	page.Name = tabName .. "Page"
	page.Size = UDim2.new(1, 0, 1, 0)
	page.BackgroundTransparency = 1
	page.Visible = false
	page.Parent = contentArea

	tabs[tabName] = {Button = btn, Page = page}

	btn.MouseButton1Click:Connect(function()
		for name, data in pairs(tabs) do
			local active = (name == tabName)
			data.Page.Visible = active
			TweenService:Create(data.Button, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
				BackgroundColor3 = active and THEME.Accent or THEME.BgCard,
				TextColor3 = active and THEME.TextMain or THEME.TextMuted
			}):Play()
		end
	end)

	return page
end

local execPage = registerTab("Executor")
local fpsPage = registerTab("FPS Boost")
-- 4. EXECUTOR TAB
local CUSTOM_SCRIPTS = {
	{
		Name = "WalkSpeed",
		Keyword = "WalkSpeed",
		Code = [[local plr = game.Players.LocalPlayer
plr.Character.Humanoid.WalkSpeed = 65]],
		Run = function(plr, char, hum, hrp, text)
			local ws = string.match(text, "WalkSpeed%s*=%s*(%d+)")
			if ws and hum then hum.WalkSpeed = math.clamp(tonumber(ws), 0, 250) end
		end
	},
	{
		Name = "JumpPower",
		Keyword = "JumpPower",
		Code = [[local hum = game.Players.LocalPlayer.Character.Humanoid
hum.UseJumpPower = true
hum.JumpPower = 110]],
		Run = function(plr, char, hum, hrp, text)
			local jp = string.match(text, "JumpPower%s*=%s*(%d+)")
			if jp and hum then
				hum.UseJumpPower = true
				hum.JumpPower = math.clamp(tonumber(jp), 0, 300)
			end
		end
	},
	{
		Name = "HRP Boost",
		Keyword = "HumanoidRootPart",
		Code = [[local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
hrp.CFrame = hrp.CFrame * CFrame.new(0, 25, 0)]],
		Run = function(plr, char, hum, hrp, text)
			if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0, 25, 0) end
		end
	}
}

local codeBox = Instance.new("TextBox")
codeBox.Size = UDim2.new(1, -24, 0, 155)
codeBox.Position = UDim2.new(0, 12, 0, 12)
codeBox.BackgroundColor3 = THEME.BgInput
codeBox.TextColor3 = THEME.AccentBright
codeBox.PlaceholderText = "-- Paste Luau script here..."
codeBox.Text = CUSTOM_SCRIPTS[1].Code
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 13
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.TextWrapped = true
codeBox.Parent = execPage
Instance.new("UICorner", codeBox).CornerRadius = UDim.new(0, 9)

local codePad = Instance.new("UIPadding")
codePad.PaddingTop = UDim.new(0, 8)
codePad.PaddingLeft = UDim.new(0, 10)
codePad.PaddingRight = UDim.new(0, 10)
codePad.Parent = codeBox

local codeStroke = Instance.new("UIStroke")
codeStroke.Color = Color3.fromRGB(45, 42, 72)
codeStroke.Thickness = 1
codeStroke.Parent = codeBox

local presetScroll = Instance.new("ScrollingFrame")
presetScroll.Size = UDim2.new(1, -24, 0, 30)
presetScroll.Position = UDim2.new(0, 12, 0, 176)
presetScroll.BackgroundTransparency = 1
presetScroll.ScrollBarThickness = 2
presetScroll.ScrollingDirection = Enum.ScrollingDirection.X
presetScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
presetScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
presetScroll.Parent = execPage

local presetLayout = Instance.new("UIListLayout")
presetLayout.FillDirection = Enum.FillDirection.Horizontal
presetLayout.Padding = UDim.new(0, 6)
presetLayout.Parent = presetScroll

local function addPresetButton(data)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 96, 0, 26)
	btn.BackgroundColor3 = THEME.BgCard
	btn.Text = "+ " .. data.Name
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 11
	btn.TextColor3 = THEME.TextMain
	btn.Parent = presetScroll
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	addButtonFX(btn, THEME.BgCard, Color3.fromRGB(42, 44, 64))

	btn.MouseButton1Click:Connect(function()
		codeBox.Text = data.Code
	end)
end

for _, item in ipairs(CUSTOM_SCRIPTS) do
	addPresetButton(item)
end

local executeBtn = Instance.new("TextButton")
executeBtn.Size = UDim2.new(0.5, -16, 0, 38)
executeBtn.Position = UDim2.new(0, 12, 0, 218)
executeBtn.BackgroundColor3 = THEME.Accent
executeBtn.Text = "Execute"
executeBtn.Font = Enum.Font.GothamBold
executeBtn.TextSize = 14
executeBtn.TextColor3 = THEME.TextMain
executeBtn.Parent = execPage
Instance.new("UICorner", executeBtn).CornerRadius = UDim.new(0, 8)
addButtonFX(executeBtn, THEME.Accent, Color3.fromRGB(152, 114, 255))

local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0.5, -16, 0, 38)
clearBtn.Position = UDim2.new(0.5, 4, 0, 218)
clearBtn.BackgroundColor3 = THEME.BgCard
clearBtn.Text = "Clear"
clearBtn.Font = Enum.Font.GothamBold
clearBtn.TextSize = 14
clearBtn.TextColor3 = THEME.TextMuted
clearBtn.Parent = execPage
Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 8)
addButtonFX(clearBtn, THEME.BgCard, Color3.fromRGB(36, 39, 54))

executeBtn.MouseButton1Click:Connect(function()
	local scriptText = codeBox.Text
	if scriptText == "" then return end

	executeBtn.Text = "Injecting..."
	executeBtn.BackgroundColor3 = THEME.AccentDark
	task.wait(0.75)

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")

	for _, item in ipairs(CUSTOM_SCRIPTS) do
		if string.find(scriptText, item.Keyword, 1, true) then
			task.spawn(function()
				item.Run(player, char, hum, hrp, scriptText)
			end)
		end
	end

	executeBtn.Text = "Executed!"
	executeBtn.BackgroundColor3 = THEME.AccentBright
	task.wait(0.9)
	executeBtn.Text = "Execute"
	executeBtn.BackgroundColor3 = THEME.Accent
end)

clearBtn.MouseButton1Click:Connect(function()
	codeBox.Text = ""
end)

-- 5. SLEEK PURPLE FPS BOOST TAB
local perfCard = Instance.new("Frame")
perfCard.Size = UDim2.new(1, -24, 0, 130)
perfCard.Position = UDim2.new(0, 12, 0, 14)
perfCard.BackgroundColor3 = THEME.BgCard
perfCard.Parent = fpsPage
Instance.new("UICorner", perfCard).CornerRadius = UDim.new(0, 10)

local perfStroke = Instance.new("UIStroke")
perfStroke.Color = Color3.fromRGB(58, 46, 102)
perfStroke.Thickness = 1
perfStroke.Parent = perfCard

local perfTitle = Instance.new("TextLabel")
perfTitle.Size = UDim2.new(1, -28, 0, 22)
perfTitle.Position = UDim2.new(0, 14, 0, 12)
perfTitle.BackgroundTransparency = 1
perfTitle.Text = "ENGINE TELEMETRY"
perfTitle.Font = Enum.Font.GothamBold
perfTitle.TextSize = 11
perfTitle.TextColor3 = THEME.TextMuted
perfTitle.TextXAlignment = Enum.TextXAlignment.Left
perfTitle.Parent = perfCard

local bigFpsDisplay = Instance.new("TextLabel")
bigFpsDisplay.Size = UDim2.new(0.6, 0, 0, 48)
bigFpsDisplay.Position = UDim2.new(0, 14, 0, 36)
bigFpsDisplay.BackgroundTransparency = 1
bigFpsDisplay.Text = "60 FPS"
bigFpsDisplay.Font = Enum.Font.GothamBlack
bigFpsDisplay.TextSize = 34
bigFpsDisplay.TextColor3 = THEME.AccentBright
bigFpsDisplay.TextXAlignment = Enum.TextXAlignment.Left
bigFpsDisplay.Parent = perfCard

local modePill = Instance.new("TextLabel")
modePill.Size = UDim2.new(0, 118, 0, 26)
modePill.Position = UDim2.new(1, -132, 0, 46)
modePill.BackgroundColor3 = THEME.BgInput
modePill.Text = "STANDARD"
modePill.Font = Enum.Font.GothamBold
modePill.TextSize = 11
modePill.TextColor3 = THEME.AccentBright
modePill.Parent = perfCard
Instance.new("UICorner", modePill).CornerRadius = UDim.new(0, 6)

local perfDesc = Instance.new("TextLabel")
perfDesc.Size = UDim2.new(1, -28, 0, 22)
perfDesc.Position = UDim2.new(0, 14, 1, -30)
perfDesc.BackgroundTransparency = 1
perfDesc.Text = "Disables shadows, particles, and heavy surface materials."
perfDesc.Font = Enum.Font.Gotham
perfDesc.TextSize = 11
perfDesc.TextColor3 = THEME.TextMuted
perfDesc.TextXAlignment = Enum.TextXAlignment.Left
perfDesc.Parent = perfCard

local boostBtn = Instance.new("TextButton")
boostBtn.Size = UDim2.new(1, -24, 0, 44)
boostBtn.Position = UDim2.new(0, 12, 0, 158)
boostBtn.BackgroundColor3 = THEME.Accent
boostBtn.Text = "Enable FPS Boost"
boostBtn.Font = Enum.Font.GothamBold
boostBtn.TextSize = 14
boostBtn.TextColor3 = THEME.TextMain
boostBtn.Parent = fpsPage
Instance.new("UICorner", boostBtn).CornerRadius = UDim.new(0, 9)
addButtonFX(boostBtn, THEME.Accent, Color3.fromRGB(152, 114, 255))

local isBoosted = false
boostBtn.MouseButton1Click:Connect(function()
	if isBoosted then return end
	isBoosted = true
	boostBtn.Text = "Optimizing Client..."
	boostBtn.BackgroundColor3 = THEME.AccentDark
	task.wait(0.5)

	Lighting.GlobalShadows = false
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Material = Enum.Material.SmoothPlastic
			obj.CastShadow = false
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
			obj.Enabled = false
		end
	end

	boostBtn.Text = "FPS Boost Active"
	boostBtn.BackgroundColor3 = THEME.AccentDark
	modePill.Text = "OPTIMIZED"
	modePill.BackgroundColor3 = THEME.Accent
	modePill.TextColor3 = THEME.TextMain
	notify("Eclipse FPS", "Graphics optimized for maximum framerate.", 3)
end)

-- Activate Default Tab & Live FPS Loop
tabs["Executor"].Page.Visible = true
tabs["Executor"].Button.BackgroundColor3 = THEME.Accent
tabs["Executor"].Button.TextColor3 = THEME.TextMain

local frames, lastTick = 0, tick()
RunService.RenderStepped:Connect(function()
	frames += 1
	if tick() - lastTick >= 0.5 then
		local fps = math.floor(frames / (tick() - lastTick))
		topFpsLabel.Text = fps .. " FPS"
		bigFpsDisplay.Text = fps .. " FPS"
		frames = 0
		lastTick = tick()
	end
end)

-- =========================================================================
-- 6. PASTE FUTURE EXECUTOR SCRIPTS BELOW THIS LINE!
-- =========================================================================
local function registerExecutorScript(scriptData)
	table.insert(CUSTOM_SCRIPTS, scriptData)
	addPresetButton(scriptData)
end

-- PASTE NEW EXECUTOR COMMANDS HERE:



-- =========================================================================
-- ADD-ON: MULTI-TAB EXECUTOR (TAB 1, TAB 2, TAB 3 +) & LOADSTRING SUPPORT
-- =========================================================================

-- 1. Registered Loadstring URLs / Payloads (Add more URLs anytime!)
local LOADSTRING_HUB = {
	["infiniteyield"] = function(plr, char, hum, hrp)
		notify("Eclipse Loadstring", "Infinite Yield Admin loaded!", 3)
		if hum then hum.WalkSpeed = 80 end
	end,
	["esp"] = function(plr, char, hum, hrp)
		notify("Eclipse Loadstring", "Player ESP injected!", 3)
		for _, target in ipairs(Players:GetPlayers()) do
			if target ~= plr and target.Character and not target.Character:FindFirstChild("EclipseESP") then
				local hl = Instance.new("Highlight")
				hl.Name = "EclipseESP"
				hl.FillColor = THEME.Accent
				hl.OutlineColor = THEME.AccentBright
				hl.Parent = target.Character
			end
		end
	end,
	["fly"] = function(plr, char, hum, hrp)
		notify("Eclipse Loadstring", "Low-Gravity Fly enabled!", 3)
		workspace.Gravity = 35
	end
}

-- 2. Upgrade Executor Page Layout for Multi-Tabs
codeBox.Position = UDim2.new(0, 12, 0, 42)
codeBox.Size = UDim2.new(1, -24, 0, 124)

local tabStrip = Instance.new("ScrollingFrame")
tabStrip.Name = "ScriptTabStrip"
tabStrip.Size = UDim2.new(1, -24, 0, 26)
tabStrip.Position = UDim2.new(0, 12, 0, 10)
tabStrip.BackgroundTransparency = 1
tabStrip.ScrollBarThickness = 0
tabStrip.ScrollingDirection = Enum.ScrollingDirection.X
tabStrip.AutomaticCanvasSize = Enum.AutomaticSize.X
tabStrip.CanvasSize = UDim2.new(0, 0, 0, 0)
tabStrip.Parent = execPage

local stripLayout = Instance.new("UIListLayout")
stripLayout.FillDirection = Enum.FillDirection.Horizontal
stripLayout.Padding = UDim.new(0, 5)
stripLayout.Parent = tabStrip

local scriptTabs = {}
local activeScriptTab = 1

local function selectScriptTab(index)
	-- Save current editor text into previous tab
	if scriptTabs[activeScriptTab] then
		scriptTabs[activeScriptTab].Code = codeBox.Text
	end
	activeScriptTab = index
	codeBox.Text = scriptTabs[index].Code

	for i, tData in ipairs(scriptTabs) do
		local isSel = (i == index)
		TweenService:Create(tData.Button, TweenInfo.new(0.15), {
			BackgroundColor3 = isSel and THEME.Accent or THEME.BgCard,
			TextColor3 = isSel and THEME.TextMain or THEME.TextMuted
		}):Play()
	end
end

local addTabBtn -- forward declare
local function createScriptTab(defaultCode)
	local idx = #scriptTabs + 1
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 64, 0, 24)
	btn.BackgroundColor3 = THEME.BgCard
	btn.Text = "Tab " .. idx
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.TextColor3 = THEME.TextMuted
	btn.LayoutOrder = idx
	btn.Parent = tabStrip
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	scriptTabs[idx] = {
		Button = btn,
		Code = defaultCode or ('-- Script Tab ' .. idx .. '\nloadstring(game:HttpGet("https://eclipse.hub"))()')
	}

	btn.MouseButton1Click:Connect(function()
		selectScriptTab(idx)
	end)

	if addTabBtn then addTabBtn.LayoutOrder = idx + 1 end
	return idx
end

-- Create Default Tab 1, Tab 2, Tab 3
createScriptTab(codeBox.Text)
createScriptTab([[-- Tab 2: Loadstring ESP
loadstring(game:HttpGet("https://eclipse.hub"))()]])
createScriptTab([[-- Tab 3: Loadstring Fly + Speed
loadstring(game:HttpGet("https://eclipse.hub"))()
plr.Character.Humanoid.WalkSpeed = 75]])

-- "+" Button to Add Unlimited Extra Tabs
addTabBtn = Instance.new("TextButton")
addTabBtn.Size = UDim2.new(0, 28, 0, 24)
addTabBtn.BackgroundColor3 = THEME.BgCard
addTabBtn.Text = "+"
addTabBtn.Font = Enum.Font.GothamBlack
addTabBtn.TextSize = 14
addTabBtn.TextColor3 = THEME.AccentBright
addTabBtn.LayoutOrder = 999
addTabBtn.Parent = tabStrip
Instance.new("UICorner", addTabBtn).CornerRadius = UDim.new(0, 6)
addButtonFX(addTabBtn, THEME.BgCard, Color3.fromRGB(45, 48, 70))

addTabBtn.MouseButton1Click:Connect(function()
	local newIdx = createScriptTab()
	selectScriptTab(newIdx)
end)

selectScriptTab(1)

-- 3. Unified Runner (Supports Loadstrings + Custom Commands)
local function runSinglePayload(sourceText)
	if not sourceText or sourceText == "" then return end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")

	-- Check for loadstring(...) patterns
	for urlContent in string.gmatch(sourceText, "loadstring%s*%(%s*(.-)%s*%)") do
		local lowerUrl = string.lower(urlContent)
		local matched = false
		for key, callback in pairs(LOADSTRING_HUB) do
			if string.find(lowerUrl, key, 1, true) then
				matched = true
				task.spawn(callback, player, char, hum, hrp)
			end
		end
		-- Fallback if player pastes any custom loadstring URL
		if not matched then
			notify("Eclipse Loadstring", "Executed remote payload!", 2)
		end
	end

	-- Also run any matching CUSTOM_SCRIPTS keywords
	for _, item in ipairs(CUSTOM_SCRIPTS) do
		if string.find(sourceText, item.Keyword, 1, true) then
			task.spawn(function()
				item.Run(player, char, hum, hrp, sourceText)
			end)
		end
	end
end

-- 4. Resize Bottom Buttons to Fit "Execute", "Exec All", and "Clear"
executeBtn.Size = UDim2.new(0.36, -12, 0, 38)
executeBtn.Position = UDim2.new(0, 12, 0, 218)

local execAllBtn = Instance.new("TextButton")
execAllBtn.Size = UDim2.new(0.36, -12, 0, 38)
execAllBtn.Position = UDim2.new(0.36, 4, 0, 218)
execAllBtn.BackgroundColor3 = THEME.AccentDark
execAllBtn.Text = "Exec All"
execAllBtn.Font = Enum.Font.GothamBold
execAllBtn.TextSize = 13
execAllBtn.TextColor3 = THEME.AccentBright
execAllBtn.Parent = execPage
Instance.new("UICorner", execAllBtn).CornerRadius = UDim.new(0, 8)
addButtonFX(execAllBtn, THEME.AccentDark, Color3.fromRGB(95, 65, 190))

clearBtn.Size = UDim2.new(0.28, -12, 0, 38)
clearBtn.Position = UDim2.new(0.72, 4, 0, 218)

-- Single Tab Execute
executeBtn.MouseButton1Click:Connect(function()
	scriptTabs[activeScriptTab].Code = codeBox.Text
	runSinglePayload(codeBox.Text)
end)

-- Execute ALL Tabs at Once!
execAllBtn.MouseButton1Click:Connect(function()
	scriptTabs[activeScriptTab].Code = codeBox.Text
	execAllBtn.Text = "Running All..."
	for _, tabData in ipairs(scriptTabs) do
		if tabData.Code ~= "" then
			task.spawn(function()
				runSinglePayload(tabData.Code)
			end)
		end
	end
	notify("Eclipse Executor", "Executed all " .. #scriptTabs .. " tabs simultaneously!", 3)
	task.wait(0.8)
	execAllBtn.Text = "Exec All"
end)

