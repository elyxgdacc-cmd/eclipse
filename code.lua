-- =========================================================================
-- ADD-ON: ECLIPSE LOGO, MINIMIZE (-), UNLOAD (X) & PURPLE FPS THEME
-- =========================================================================
local LOGO_IMAGE_ID = "rbxassetid://128926813483129"

local UserInputService = game:GetService("UserInputService")
local savedPos = mainFrame.Position

-- Add Small Logo Icon to Top Bar & Shift Title
local topLogo = Instance.new("ImageLabel")
topLogo.Size = UDim2.new(0, 24, 0, 24)
topLogo.Position = UDim2.new(0, 12, 0.5, -12)
topLogo.BackgroundTransparency = 1
topLogo.Image = LOGO_IMAGE_ID
topLogo.Parent = topBar

local topLogoCorner = Instance.new("UICorner")
topLogoCorner.CornerRadius = UDim.new(1, 0)
topLogoCorner.Parent = topLogo

for _, child in ipairs(topBar:GetChildren()) do
	if child:IsA("TextLabel") and child.Name ~= "TopFpsLabel" then
		child.Position = UDim2.new(0, 44, 0, 0)
	end
end

-- Restyle Top Bar FPS Label to Purple & shift left for - and X buttons
topFpsLabel.Position = UDim2.new(1, -172, 0, 0)
topFpsLabel.Size = UDim2.new(0, 90, 1, 0)
topFpsLabel.TextColor3 = Color3.fromRGB(175, 140, 255)

-- Restyle FPS Boost Page from Green to Sleek Purple
bigFpsDisplay.TextColor3 = Color3.fromRGB(175, 140, 255)
bigFpsDisplay.BackgroundColor3 = Color3.fromRGB(15, 16, 22)
local fpsStroke = Instance.new("UIStroke")
fpsStroke.Color = Color3.fromRGB(65, 50, 115)
fpsStroke.Thickness = 1
fpsStroke.Parent = bigFpsDisplay

boostBtn.BackgroundColor3 = Color3.fromRGB(130, 95, 255)
boostBtn.MouseButton1Click:Connect(function()
	task.wait(0.55)
	boostBtn.BackgroundColor3 = Color3.fromRGB(75, 55, 155)
end)

-- Create Minimized Floating Logo Button
local logoBtn = Instance.new("ImageButton")
logoBtn.Name = "EclipseLogoBtn"
logoBtn.Size = UDim2.new(0, 54, 0, 54)
logoBtn.Position = UDim2.new(0, 24, 0.5, -27)
logoBtn.BackgroundColor3 = Color3.fromRGB(20, 21, 30)
logoBtn.Image = LOGO_IMAGE_ID
logoBtn.ScaleType = Enum.ScaleType.Fit
logoBtn.Visible = false
logoBtn.AutoButtonColor = false
logoBtn.Parent = screenGui

local logoCorner = Instance.new("UICorner")
logoCorner.CornerRadius = UDim.new(1, 0)
logoCorner.Parent = logoBtn

local logoStroke = Instance.new("UIStroke")
logoStroke.Color = Color3.fromRGB(145, 110, 255)
logoStroke.Thickness = 2
logoStroke.Parent = logoBtn

-- Create "-" Minimize & "X" Unload Buttons in Top Bar
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -70, 0.5, -14)
minBtn.BackgroundColor3 = Color3.fromRGB(36, 39, 50)
minBtn.Text = "-"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.TextColor3 = Color3.fromRGB(220, 220, 240)
minBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 7)
minCorner.Parent = minBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -36, 0.5, -14)
closeBtn.BackgroundColor3 = Color3.fromRGB(55, 32, 48)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.TextColor3 = Color3.fromRGB(255, 120, 150)
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 7)
closeCorner.Parent = closeBtn

-- Minimize into Logo & Restore
minBtn.MouseButton1Click:Connect(function()
	savedPos = mainFrame.Position
	local shrink = TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = logoBtn.Position
	})
	shrink:Play()
	shrink.Completed:Connect(function()
		mainFrame.Visible = false
		logoBtn.Visible = true
	end)
end)

logoBtn.MouseButton1Click:Connect(function()
	logoBtn.Visible = false
	mainFrame.Visible = true
	TweenService:Create(mainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 480, 0, 310),
		Position = savedPos
	}):Play()
end)

-- Unload Panel on "X" Click
closeBtn.MouseButton1Click:Connect(function()
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = "Eclipse Panel", Text = "Panel unloaded.", Duration = 2})
	end)
	local unloadTween = TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(mainFrame.Position.X.Scale, mainFrame.Position.X.Offset + 240, mainFrame.Position.Y.Scale, mainFrame.Position.Y.Offset + 155)
	})
	unloadTween:Play()
	unloadTween.Completed:Connect(function()
		screenGui:Destroy()
	end)
end)

-- Make Floating Logo Draggable
local lDrag, lInput, lStart, lPos
logoBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		lDrag = true
		lStart = input.Position
		lPos = logoBtn.Position
	end
end)
logoBtn.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		lInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == lInput and lDrag then
		local delta = input.Position - lStart
		logoBtn.Position = UDim2.new(lPos.X.Scale, lPos.X.Offset + delta.X, lPos.Y.Scale, lPos.Y.Offset + delta.Y)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		lDrag = false
	end
end)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Notification Helper
local function sendNotification(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = duration or 3
		})
	end)
end

-- Loading Sequence
sendNotification("Eclipse Panel", "Panel is loading...", 2)
task.wait(2)
sendNotification("Eclipse Panel", "Panel loaded successfully!", 3)

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "EclipseGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Main Panel Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(115, 85, 255)
mainStroke.Thickness = 1.5
mainStroke.Parent = mainFrame

TweenService:Create(mainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
	Size = UDim2.new(0, 480, 0, 310),
	Position = UDim2.new(0.5, -240, 0.5, -155)
}):Play()

-- Top Bar
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 42)
topBar.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 200, 1, 0)
titleLabel.Position = UDim2.new(0, 16, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "ECLIPSE // v1.0"
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.TextColor3 = Color3.fromRGB(240, 240, 250)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Name = "TopFpsLabel"
fpsLabel.Size = UDim2.new(0, 110, 1, 0)
fpsLabel.Position = UDim2.new(1, -125, 0, 0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: 60"
fpsLabel.Font = Enum.Font.Code
fpsLabel.TextSize = 14
fpsLabel.TextColor3 = Color3.fromRGB(115, 255, 160)
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsLabel.Parent = topBar

-- Dragging Logic
local dragging, dragInput, dragStart, startPos
topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
	end
end)
topBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

-- Sidebar & Content Container
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 120, 1, -42)
sidebar.Position = UDim2.new(0, 0, 0, 42)
sidebar.BackgroundColor3 = Color3.fromRGB(25, 27, 34)
sidebar.BorderSizePixel = 0
sidebar.Parent = mainFrame

local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -120, 1, -42)
contentArea.Position = UDim2.new(0, 120, 0, 42)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainFrame
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = playerGui:WaitForChild("EclipseGui")
local mainFrame = screenGui:WaitForChild("MainFrame")
local contentArea = mainFrame:WaitForChild("ContentArea")

-- =========================================================================
-- FUTURE EXECUTOR SCRIPTS: PASTE NEW COMMANDS BELOW!
-- =========================================================================
local CUSTOM_SCRIPTS = {
	{
		Name = "+ WalkSpeed",
		Keyword = "WalkSpeed",
		Code = [[local hum = game.Players.LocalPlayer.Character.Humanoid
hum.WalkSpeed = 65]],
		Run = function(plr, char, hum, hrp, scriptText)
			local ws = string.match(scriptText, "WalkSpeed%s*=%s*(%d+)")
			if ws and hum then hum.WalkSpeed = math.clamp(tonumber(ws), 0, 250) end
		end
	},
	{
		Name = "+ JumpPower",
		Keyword = "JumpPower",
		Code = [[local hum = game.Players.LocalPlayer.Character.Humanoid
hum.UseJumpPower = true
hum.JumpPower = 110]],
		Run = function(plr, char, hum, hrp, scriptText)
			local jp = string.match(scriptText, "JumpPower%s*=%s*(%d+)")
			if jp and hum then
				hum.UseJumpPower = true
				hum.JumpPower = math.clamp(tonumber(jp), 0, 300)
			end
		end
	},
	{
		Name = "+ HRP Boost",
		Keyword = "HumanoidRootPart",
		Code = [[local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
hrp.CFrame = hrp.CFrame * CFrame.new(0, 25, 0)]],
		Run = function(plr, char, hum, hrp, scriptText)
			if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0, 25, 0) end
		end
	},
	-- PASTE NEW SCRIPTS BELOW THIS LINE:
	
}
-- =========================================================================

-- Executor Page
local execPage = Instance.new("Frame")
execPage.Name = "ExecutorPage"
execPage.Size = UDim2.new(1, 0, 1, 0)
execPage.BackgroundTransparency = 1
execPage.Parent = contentArea

local codeBox = Instance.new("TextBox")
codeBox.Size = UDim2.new(1, -24, 0, 150)
codeBox.Position = UDim2.new(0, 12, 0, 12)
codeBox.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
codeBox.TextColor3 = Color3.fromRGB(160, 235, 175)
codeBox.PlaceholderText = "-- Paste Luau script here..."
codeBox.Text = CUSTOM_SCRIPTS and CUSTOM_SCRIPTS.Code or ""
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 13
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.TextWrapped = true
codeBox.Parent = execPage

local codeCorner = Instance.new("UICorner")
codeCorner.CornerRadius = UDim.new(0, 8)
codeCorner.Parent = codeBox

-- Auto-Scrolling Preset Bar
local presetScroll = Instance.new("ScrollingFrame")
presetScroll.Size = UDim2.new(1, -24, 0, 32)
presetScroll.Position = UDim2.new(0, 12, 0, 170)
presetScroll.BackgroundTransparency = 1
presetScroll.ScrollBarThickness = 2
presetScroll.ScrollingDirection = Enum.ScrollingDirection.X
presetScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
presetScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
presetScroll.Parent = execPage

local listLayout = Instance.new("UIListLayout")
listLayout.FillDirection = Enum.FillDirection.Horizontal
listLayout.Padding = UDim.new(0, 6)
listLayout.Parent = presetScroll

for _, scriptData in ipairs(CUSTOM_SCRIPTS) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 102, 0, 26)
	btn.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
	btn.Text = scriptData.Name
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 11
	btn.TextColor3 = Color3.fromRGB(200, 205, 225)
	btn.Parent = presetScroll

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = btn

	btn.MouseButton1Click:Connect(function()
		codeBox.Text = scriptData.Code
	end)
end

-- Execute & Clear Buttons
local executeBtn = Instance.new("TextButton")
executeBtn.Size = UDim2.new(0.5, -16, 0, 36)
executeBtn.Position = UDim2.new(0, 12, 0, 215)
executeBtn.BackgroundColor3 = Color3.fromRGB(115, 85, 255)
executeBtn.Text = "Execute"
executeBtn.Font = Enum.Font.GothamBold
executeBtn.TextSize = 14
executeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
executeBtn.Parent = execPage

local execCorner = Instance.new("UICorner")
execCorner.CornerRadius = UDim.new(0, 8)
execCorner.Parent = executeBtn

local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0.5, -16, 0, 36)
clearBtn.Position = UDim2.new(0.5, 4, 0, 215)
clearBtn.BackgroundColor3 = Color3.fromRGB(45, 48, 60)
clearBtn.Text = "Clear"
clearBtn.Font = Enum.Font.GothamBold
clearBtn.TextSize = 14
clearBtn.TextColor3 = Color3.fromRGB(230, 230, 240)
clearBtn.Parent = execPage

local clearCorner = Instance.new("UICorner")
clearCorner.CornerRadius = UDim.new(0, 8)
clearCorner.Parent = clearBtn

executeBtn.MouseButton1Click:Connect(function()
	local scriptText = codeBox.Text
	if scriptText == "" then return end

	executeBtn.Text = "Loading..."
	executeBtn.BackgroundColor3 = Color3.fromRGB(85, 65, 190)
	task.wait(0.8)

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")

	for _, scriptData in ipairs(CUSTOM_SCRIPTS) do
		if string.find(scriptText, scriptData.Keyword, 1, true) then
			task.spawn(function()
				scriptData.Run(player, char, hum, hrp, scriptText)
			end)
		end
	end

	executeBtn.Text = "Executed!"
	executeBtn.BackgroundColor3 = Color3.fromRGB(65, 190, 120)
	task.wait(1)
	executeBtn.Text = "Execute"
	executeBtn.BackgroundColor3 = Color3.fromRGB(115, 85, 255)
end)

clearBtn.MouseButton1Click:Connect(function()
	codeBox.Text = ""
end)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = playerGui:WaitForChild("EclipseGui")
local mainFrame = screenGui:WaitForChild("MainFrame")
local sidebar = mainFrame:WaitForChild("Sidebar")
local topBar = mainFrame:WaitForChild("TopBar")
local topFpsLabel = topBar:WaitForChild("TopFpsLabel")
local contentArea = mainFrame:WaitForChild("ContentArea")
local execPage = contentArea:WaitForChild("ExecutorPage")

-- Tab Buttons
local function createTabButton(name, yPos)
	local btn = Instance.new("TextButton")
	btn.Name = name .. "Tab"
	btn.Size = UDim2.new(1, -16, 0, 36)
	btn.Position = UDim2.new(0, 8, 0, yPos)
	btn.BackgroundColor3 = Color3.fromRGB(35, 38, 48)
	btn.Text = name
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 13
	btn.TextColor3 = Color3.fromRGB(220, 220, 235)
	btn.AutoButtonColor = false
	btn.Parent = sidebar

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	return btn
end

local execTabBtn = createTabButton("Executor", 12)
local fpsTabBtn = createTabButton("FPS Boost", 56)

-- FPS Boost Tab Page
local fpsPage = Instance.new("Frame")
fpsPage.Name = "FPSPage"
fpsPage.Size = UDim2.new(1, 0, 1, 0)
fpsPage.BackgroundTransparency = 1
fpsPage.Visible = false
fpsPage.Parent = contentArea

local bigFpsDisplay = Instance.new("TextLabel")
bigFpsDisplay.Size = UDim2.new(1, -24, 0, 60)
bigFpsDisplay.Position = UDim2.new(0, 12, 0, 20)
bigFpsDisplay.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
bigFpsDisplay.Text = "Current FPS: 60"
bigFpsDisplay.Font = Enum.Font.GothamBold
bigFpsDisplay.TextSize = 22
bigFpsDisplay.TextColor3 = Color3.fromRGB(115, 255, 160)
bigFpsDisplay.Parent = fpsPage

local bigFpsCorner = Instance.new("UICorner")
bigFpsCorner.CornerRadius = UDim.new(0, 8)
bigFpsCorner.Parent = bigFpsDisplay

local boostBtn = Instance.new("TextButton")
boostBtn.Size = UDim2.new(1, -24, 0, 44)
boostBtn.Position = UDim2.new(0, 12, 0, 96)
boostBtn.BackgroundColor3 = Color3.fromRGB(115, 85, 255)
boostBtn.Text = "Enable FPS Boost (Low Graphics)"
boostBtn.Font = Enum.Font.GothamBold
boostBtn.TextSize = 14
boostBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
boostBtn.Parent = fpsPage

local boostCorner = Instance.new("UICorner")
boostCorner.CornerRadius = UDim.new(0, 8)
boostCorner.Parent = boostBtn

-- FPS Boost Optimization
local boosted = false
boostBtn.MouseButton1Click:Connect(function()
	if boosted then return end
	boosted = true
	boostBtn.Text = "Optimizing..."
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

	boostBtn.Text = "FPS Boost Active!"
	boostBtn.BackgroundColor3 = Color3.fromRGB(65, 190, 120)

	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = "Eclipse FPS",
			Text = "Graphics optimized for maximum FPS.",
			Duration = 3
		})
	end)
end)

-- Tab Switching
local function switchTab(selectedTab)
	if selectedTab == "Executor" then
		execPage.Visible = true
		fpsPage.Visible = false
		TweenService:Create(execTabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(115, 85, 255)}):Play()
		TweenService:Create(fpsTabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(35, 38, 48)}):Play()
	else
		execPage.Visible = false
		fpsPage.Visible = true
		TweenService:Create(fpsTabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(115, 85, 255)}):Play()
		TweenService:Create(execTabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(35, 38, 48)}):Play()
	end
end

switchTab("Executor")
execTabBtn.MouseButton1Click:Connect(function() switchTab("Executor") end)
fpsTabBtn.MouseButton1Click:Connect(function() switchTab("FPS") end)

-- Live FPS Counter Loop
local frameCount = 0
local lastTime = tick()

RunService.RenderStepped:Connect(function()
	frameCount += 1
	if tick() - lastTime >= 0.5 then
		local currentFps = math.floor(frameCount / (tick() - lastTime))
		topFpsLabel.Text = "FPS: " .. currentFps
		bigFpsDisplay.Text = "Current FPS: " .. currentFps
		frameCount = 0
		lastTime = tick()
	end
end)

-- =========================================================================
-- FUTURE PANEL ADD-ONS SECTION: PASTE ANY EXTRA UI/KEYBIND ADD-ONS BELOW!
-- (You already have screenGui, mainFrame, topBar, sidebar, and contentArea)
-- =========================================================================
-- =========================================================================
-- ADD-ON: ECLIPSE LOGO, MINIMIZE (-), UNLOAD (X) & PURPLE FPS THEME
-- =========================================================================
local LOGO_IMAGE_ID = "rbxassetid://128926813483129"

local UserInputService = game:GetService("UserInputService")
local savedPos = mainFrame.Position

-- Add Small Logo Icon to Top Bar & Shift Title
local topLogo = Instance.new("ImageLabel")
topLogo.Size = UDim2.new(0, 24, 0, 24)
topLogo.Position = UDim2.new(0, 12, 0.5, -12)
topLogo.BackgroundTransparency = 1
topLogo.Image = LOGO_IMAGE_ID
topLogo.Parent = topBar

local topLogoCorner = Instance.new("UICorner")
topLogoCorner.CornerRadius = UDim.new(1, 0)
topLogoCorner.Parent = topLogo

for _, child in ipairs(topBar:GetChildren()) do
	if child:IsA("TextLabel") and child.Name ~= "TopFpsLabel" then
		child.Position = UDim2.new(0, 44, 0, 0)
	end
end

-- Restyle Top Bar FPS Label to Purple & shift left for - and X buttons
topFpsLabel.Position = UDim2.new(1, -172, 0, 0)
topFpsLabel.Size = UDim2.new(0, 90, 1, 0)
topFpsLabel.TextColor3 = Color3.fromRGB(175, 140, 255)

-- Restyle FPS Boost Page from Green to Sleek Purple
bigFpsDisplay.TextColor3 = Color3.fromRGB(175, 140, 255)
bigFpsDisplay.BackgroundColor3 = Color3.fromRGB(15, 16, 22)
local fpsStroke = Instance.new("UIStroke")
fpsStroke.Color = Color3.fromRGB(65, 50, 115)
fpsStroke.Thickness = 1
fpsStroke.Parent = bigFpsDisplay

boostBtn.BackgroundColor3 = Color3.fromRGB(130, 95, 255)
boostBtn.MouseButton1Click:Connect(function()
	task.wait(0.55)
	boostBtn.BackgroundColor3 = Color3.fromRGB(75, 55, 155)
end)

-- Create Minimized Floating Logo Button
local logoBtn = Instance.new("ImageButton")
logoBtn.Name = "EclipseLogoBtn"
logoBtn.Size = UDim2.new(0, 54, 0, 54)
logoBtn.Position = UDim2.new(0, 24, 0.5, -27)
logoBtn.BackgroundColor3 = Color3.fromRGB(20, 21, 30)
logoBtn.Image = LOGO_IMAGE_ID
logoBtn.ScaleType = Enum.ScaleType.Fit
logoBtn.Visible = false
logoBtn.AutoButtonColor = false
logoBtn.Parent = screenGui

local logoCorner = Instance.new("UICorner")
logoCorner.CornerRadius = UDim.new(1, 0)
logoCorner.Parent = logoBtn

local logoStroke = Instance.new("UIStroke")
logoStroke.Color = Color3.fromRGB(145, 110, 255)
logoStroke.Thickness = 2
logoStroke.Parent = logoBtn

-- Create "-" Minimize & "X" Unload Buttons in Top Bar
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -70, 0.5, -14)
minBtn.BackgroundColor3 = Color3.fromRGB(36, 39, 50)
minBtn.Text = "-"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.TextColor3 = Color3.fromRGB(220, 220, 240)
minBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 7)
minCorner.Parent = minBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -36, 0.5, -14)
closeBtn.BackgroundColor3 = Color3.fromRGB(55, 32, 48)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.TextColor3 = Color3.fromRGB(255, 120, 150)
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 7)
closeCorner.Parent = closeBtn

-- Minimize into Logo & Restore
minBtn.MouseButton1Click:Connect(function()
	savedPos = mainFrame.Position
	local shrink = TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = logoBtn.Position
	})
	shrink:Play()
	shrink.Completed:Connect(function()
		mainFrame.Visible = false
		logoBtn.Visible = true
	end)
end)

logoBtn.MouseButton1Click:Connect(function()
	logoBtn.Visible = false
	mainFrame.Visible = true
	TweenService:Create(mainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 480, 0, 310),
		Position = savedPos
	}):Play()
end)

-- Unload Panel on "X" Click
closeBtn.MouseButton1Click:Connect(function()
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = "Eclipse Panel", Text = "Panel unloaded.", Duration = 2})
	end)
	local unloadTween = TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(mainFrame.Position.X.Scale, mainFrame.Position.X.Offset + 240, mainFrame.Position.Y.Scale, mainFrame.Position.Y.Offset + 155)
	})
	unloadTween:Play()
	unloadTween.Completed:Connect(function()
		screenGui:Destroy()
	end)
end)

-- Make Floating Logo Draggable
local lDrag, lInput, lStart, lPos
logoBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		lDrag = true
		lStart = input.Position
		lPos = logoBtn.Position
	end
end)
logoBtn.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		lInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == lInput and lDrag then
		local delta = input.Position - lStart
		logoBtn.Position = UDim2.new(lPos.X.Scale, lPos.X.Offset + delta.X, lPos.Y.Scale, lPos.Y.Offset + delta.Y)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		lDrag = false
	end
end)


