-- ════════════════════════════════════════════════
-- IMMORTAL HUB
-- ════════════════════════════════════════════════

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer

local items = ReplicatedStorage:WaitForChild("items")
local bombTemplate = items:WaitForChild("bomb")
local sandboxConnection = ReplicatedStorage:WaitForChild("sandboxconnection")
local spawnObject = sandboxConnection:WaitForChild("spawnobject")
local toggleRemote = ReplicatedStorage:WaitForChild("toggle")

local BOMB_ARGS_TEMPLATE = {
	color = Color3.new(1, 1, 1),
	ammo = "",
	grade = 0,
	fluids = { { name = "", value = "" } }
}

local C = {
	bg         = Color3.fromRGB(7, 8, 12),
	panel      = Color3.fromRGB(13, 15, 21),
	panel2     = Color3.fromRGB(19, 22, 30),
	panel3     = Color3.fromRGB(28, 32, 43),
	panel4     = Color3.fromRGB(40, 45, 58),
	accent     = Color3.fromRGB(94, 176, 255),
	accentDim  = Color3.fromRGB(52, 110, 178),
	danger     = Color3.fromRGB(235, 72, 84),
	dangerHi   = Color3.fromRGB(255, 110, 122),
	good       = Color3.fromRGB(72, 224, 112),
	warn       = Color3.fromRGB(246, 204, 58),
	text       = Color3.fromRGB(234, 238, 247),
	sub        = Color3.fromRGB(126, 136, 152),
	outline    = Color3.fromRGB(30, 34, 44),
}

local gui = Instance.new("ScreenGui")
gui.Name = "ImmortalHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = localPlayer:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 640, 0, 520)
main.Position = UDim2.new(0.5, -320, 0.5, -260)
main.BackgroundColor3 = C.panel
main.BorderSizePixel = 0
main.Active = true
main.ZIndex = 1
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = C.outline
mainStroke.Thickness = 1
mainStroke.Transparency = 0
mainStroke.Parent = main

local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(19, 22, 30)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 12, 17)),
})
mainGrad.Rotation = 45
mainGrad.Parent = main

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

main.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 60)
header.BackgroundColor3 = C.panel2
header.BorderSizePixel = 0
header.ZIndex = 2
header.Parent = main

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 16)
headerCorner.Parent = header

local headerFix = Instance.new("Frame")
headerFix.Size = UDim2.new(1, 0, 0, 16)
headerFix.Position = UDim2.new(0, 0, 1, -16)
headerFix.BackgroundColor3 = C.panel2
headerFix.BorderSizePixel = 0
headerFix.ZIndex = 2
headerFix.Parent = header

local headerGrad = Instance.new("UIGradient")
headerGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 35, 48)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 18, 25)),
})
headerGrad.Rotation = 90
headerGrad.Parent = header

local brandDot = Instance.new("Frame")
brandDot.Size = UDim2.new(0, 10, 0, 10)
brandDot.Position = UDim2.new(0, 22, 0, 25)
brandDot.BackgroundColor3 = C.accent
brandDot.BorderSizePixel = 0
brandDot.ZIndex = 3
brandDot.Parent = header

local brandDotCorner = Instance.new("UICorner")
brandDotCorner.CornerRadius = UDim.new(1, 0)
brandDotCorner.Parent = brandDot

local brandDotGlow = Instance.new("UIStroke")
brandDotGlow.Color = C.accent
brandDotGlow.Thickness = 3
brandDotGlow.Transparency = 0.7
brandDotGlow.Parent = brandDot

local brand = Instance.new("TextLabel")
brand.Size = UDim2.new(0, 280, 0, 28)
brand.Position = UDim2.new(0, 40, 0, 7)
brand.BackgroundTransparency = 1
brand.Text = "IMMORTAL HUB"
brand.TextColor3 = C.text
brand.Font = Enum.Font.GothamBlack
brand.TextSize = 22
brand.TextXAlignment = Enum.TextXAlignment.Left
brand.ZIndex = 3
brand.Parent = header

local brandSub = Instance.new("TextLabel")
brandSub.Size = UDim2.new(0, 240, 0, 16)
brandSub.Position = UDim2.new(0, 40, 0, 34)
brandSub.BackgroundTransparency = 1
brandSub.Text = "elite sandbox control"
brandSub.TextColor3 = C.sub
brandSub.Font = Enum.Font.Gotham
brandSub.TextSize = 11
brandSub.TextXAlignment = Enum.TextXAlignment.Left
brandSub.ZIndex = 3
brandSub.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 36, 0, 36)
closeBtn.Position = UDim2.new(1, -48, 0.5, -18)
closeBtn.BackgroundColor3 = C.panel3
closeBtn.BorderSizePixel = 0
closeBtn.Text = "×"
closeBtn.TextColor3 = C.sub
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 22
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 3
closeBtn.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = closeBtn

closeBtn.MouseEnter:Connect(function()
	closeBtn.BackgroundColor3 = C.danger
	closeBtn.TextColor3 = C.text
end)
closeBtn.MouseLeave:Connect(function()
	closeBtn.BackgroundColor3 = C.panel3
	closeBtn.TextColor3 = C.sub
end)
closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 124, 1, -60)
sidebar.Position = UDim2.new(0, 0, 0, 60)
sidebar.BackgroundTransparency = 1
sidebar.ZIndex = 2
sidebar.Parent = main

local sidebarLayout = Instance.new("UIListLayout")
sidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
sidebarLayout.Padding = UDim.new(0, 6)
sidebarLayout.Parent = sidebar

local sidebarPad = Instance.new("UIPadding")
sidebarPad.PaddingTop = UDim.new(0, 10)
sidebarPad.PaddingLeft = UDim.new(0, 8)
sidebarPad.PaddingRight = UDim.new(0, 8)
sidebarPad.Parent = sidebar

local sideSep = Instance.new("Frame")
sideSep.Size = UDim2.new(0, 1, 1, -24)
sideSep.Position = UDim2.new(0, 124, 0, 12)
sideSep.BackgroundColor3 = C.outline
sideSep.BorderSizePixel = 0
sideSep.ZIndex = 2
sideSep.Parent = main

local tabFrames = {}
local tabButtons = {}
local activeTab = "main"

local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -125, 1, -60)
content.Position = UDim2.new(0, 125, 0, 60)
content.BackgroundTransparency = 1
content.ZIndex = 2
content.Parent = main

local function switchTab(name)
	activeTab = name
	for k, frame in pairs(tabFrames) do
		frame.Visible = (k == name)
	end
	for k, data in pairs(tabButtons) do
		local isActive = (k == name)
		data.btn.BackgroundColor3 = isActive and C.panel3 or C.panel2
		data.bar.Visible = isActive
		data.lbl.TextColor3 = isActive and C.text or C.sub
		data.lbl.TextTransparency = 0
	end
end

local function addTab(name, label)
	local btn = Instance.new("TextButton")
	btn.Name = "Tab_" .. name
	btn.Size = UDim2.new(1, 0, 0, 52)
	btn.BackgroundColor3 = C.panel2
	btn.BorderSizePixel = 0
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.LayoutOrder = #tabButtons + 1
	btn.ZIndex = 3
	btn.Parent = sidebar

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 10)
	btnCorner.Parent = btn

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(0, 3, 0, 28)
	bar.Position = UDim2.new(0, 0, 0.5, -14)
	bar.BackgroundColor3 = C.accent
	bar.BorderSizePixel = 0
	bar.Visible = false
	bar.ZIndex = 4
	bar.Parent = btn

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = bar

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 1, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = C.sub
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.ZIndex = 4
	lbl.Parent = btn

	tabButtons[name] = { btn = btn, bar = bar, lbl = lbl }

	local frame = Instance.new("Frame")
	frame.Name = "TabFrame_" .. name
	frame.Size = UDim2.new(1, 0, 1, 0)
	frame.BackgroundTransparency = 1
	frame.Visible = false
	frame.ZIndex = 2
	frame.Parent = content
	tabFrames[name] = frame

	btn.MouseEnter:Connect(function()
		if activeTab ~= name then
			btn.BackgroundColor3 = C.panel3
		end
	end)
	btn.MouseLeave:Connect(function()
		if activeTab ~= name then
			btn.BackgroundColor3 = C.panel2
		end
	end)
	btn.MouseButton1Click:Connect(function()
		switchTab(name)
	end)
	return frame
end

local tabMain = addTab("main", "Main")
local tabESP = addTab("esp", "ESP")
local tabMove = addTab("move", "Move")
local tabMisc = addTab("misc", "Misc")

local function makeToggle(parent, y, label, default, callback)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, -24, 0, 46)
	row.Position = UDim2.new(0, 12, 0, y)
	row.BackgroundColor3 = C.panel2
	row.BorderSizePixel = 0
	row.Text = ""
	row.AutoButtonColor = false
	row.ZIndex = 3
	row.Parent = parent

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 10)
	rowCorner.Parent = row

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -72, 1, 0)
	lbl.Position = UDim2.new(0, 16, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = C.text
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 4
	lbl.Parent = row

	local track = Instance.new("Frame")
	track.Size = UDim2.new(0, 42, 0, 24)
	track.Position = UDim2.new(1, -58, 0.5, -12)
	track.BackgroundColor3 = C.panel4
	track.BorderSizePixel = 0
	track.ZIndex = 4
	track.Parent = row

	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(1, 0)
	trackCorner.Parent = track

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 18, 0, 18)
	knob.Position = UDim2.new(0, 3, 0.5, -9)
	knob.BackgroundColor3 = C.sub
	knob.BorderSizePixel = 0
	knob.ZIndex = 5
	knob.Parent = track

	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(1, 0)
	knobCorner.Parent = knob

	local state = { value = default }

	local function render()
		if state.value then
			track.BackgroundColor3 = C.accent
			knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			knob.Position = UDim2.new(1, -21, 0.5, -9)
		else
			track.BackgroundColor3 = C.panel4
			knob.BackgroundColor3 = C.sub
			knob.Position = UDim2.new(0, 3, 0.5, -9)
		end
	end

	row.MouseEnter:Connect(function() row.BackgroundColor3 = C.panel3 end)
	row.MouseLeave:Connect(function() row.BackgroundColor3 = C.panel2 end)
	row.MouseButton1Click:Connect(function()
		state.value = not state.value
		render()
		if callback then callback(state.value) end
	end)

	render()
	return state
end

local function makeNumberInput(parent, y, label, default, callback)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -24, 0, 46)
	row.Position = UDim2.new(0, 12, 0, y)
	row.BackgroundColor3 = C.panel2
	row.BorderSizePixel = 0
	row.ZIndex = 3
	row.Parent = parent

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 10)
	rowCorner.Parent = row

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -112, 1, 0)
	lbl.Position = UDim2.new(0, 16, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = C.text
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 4
	lbl.Parent = row

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0, 80, 0, 32)
	box.Position = UDim2.new(1, -92, 0.5, -16)
	box.BackgroundColor3 = C.panel3
	box.BorderSizePixel = 0
	box.Text = tostring(default)
	box.TextColor3 = C.text
	box.Font = Enum.Font.Code
	box.TextSize = 14
	box.ClearTextOnFocus = false
	box.PlaceholderText = "value"
	box.ZIndex = 4
	box.Parent = row

	local boxCorner = Instance.new("UICorner")
	boxCorner.CornerRadius = UDim.new(0, 6)
	boxCorner.Parent = box

	box.FocusLost:Connect(function()
		local n = tonumber(box.Text)
		if n then
			callback(n)
		else
			box.Text = tostring(default)
		end
	end)
	return box
end

local targetRow = Instance.new("Frame")
targetRow.Size = UDim2.new(1, -24, 0, 46)
targetRow.Position = UDim2.new(0, 12, 0, 10)
targetRow.BackgroundColor3 = C.panel2
targetRow.BorderSizePixel = 0
targetRow.ZIndex = 3
targetRow.Parent = tabMain

local targetRowCorner = Instance.new("UICorner")
targetRowCorner.CornerRadius = UDim.new(0, 10)
targetRowCorner.Parent = targetRow

local targetLabel = Instance.new("TextLabel")
targetLabel.Size = UDim2.new(1, -64, 1, 0)
targetLabel.Position = UDim2.new(0, 16, 0, 0)
targetLabel.BackgroundTransparency = 1
targetLabel.Text = "target: —"
targetLabel.TextColor3 = C.sub
targetLabel.Font = Enum.Font.GothamMedium
targetLabel.TextSize = 13
targetLabel.TextXAlignment = Enum.TextXAlignment.Left
targetLabel.ZIndex = 4
targetLabel.Parent = targetRow

local refreshBtn = Instance.new("TextButton")
refreshBtn.Size = UDim2.new(0, 36, 0, 36)
refreshBtn.Position = UDim2.new(1, -46, 0.5, -18)
refreshBtn.BackgroundColor3 = C.accent
refreshBtn.BorderSizePixel = 0
refreshBtn.Text = "R"
refreshBtn.TextColor3 = Color3.fromRGB(12, 14, 20)
refreshBtn.Font = Enum.Font.GothamBlack
refreshBtn.TextSize = 15
refreshBtn.AutoButtonColor = false
refreshBtn.ZIndex = 4
refreshBtn.Parent = targetRow

local refreshCorner = Instance.new("UICorner")
refreshCorner.CornerRadius = UDim.new(0, 8)
refreshCorner.Parent = refreshBtn

refreshBtn.MouseEnter:Connect(function()
	refreshBtn.BackgroundColor3 = C.accentDim
	refreshBtn.TextColor3 = C.text
end)
refreshBtn.MouseLeave:Connect(function()
	refreshBtn.BackgroundColor3 = C.accent
	refreshBtn.TextColor3 = Color3.fromRGB(12, 14, 20)
end)

local playerListFrame = Instance.new("ScrollingFrame")
playerListFrame.Size = UDim2.new(1, -24, 0, 250)
playerListFrame.Position = UDim2.new(0, 12, 0, 64)
playerListFrame.BackgroundColor3 = C.panel2
playerListFrame.BorderSizePixel = 0
playerListFrame.ScrollBarThickness = 4
playerListFrame.ScrollBarImageColor3 = C.accent
playerListFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
playerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
playerListFrame.ZIndex = 3
playerListFrame.Parent = tabMain

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 10)
listCorner.Parent = playerListFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = playerListFrame

local listPad = Instance.new("UIPadding")
listPad.PaddingTop = UDim.new(0, 6)
listPad.PaddingBottom = UDim.new(0, 6)
listPad.PaddingLeft = UDim.new(0, 6)
listPad.PaddingRight = UDim.new(0, 6)
listPad.Parent = playerListFrame

local selectedPlayer = nil

local function refreshPlayerList()
	for _, ch in ipairs(playerListFrame:GetChildren()) do
		if ch:IsA("TextButton") then
			ch:Destroy()
		end
	end

	local idx = 0
	for _, plr in ipairs(Players:GetPlayers()) do
		idx = idx + 1
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 0, 42)
		btn.BackgroundColor3 = (plr == selectedPlayer) and C.accent or C.panel3
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.LayoutOrder = idx
		btn.ZIndex = 4
		btn.Parent = playerListFrame

		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 8)
		btnCorner.Parent = btn

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -24, 1, 0)
		lbl.Position = UDim2.new(0, 14, 0, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = plr.Name .. (plr == localPlayer and "  · you" or "")
		lbl.TextColor3 = (plr == selectedPlayer) and Color3.fromRGB(12, 14, 20) or C.text
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 13
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.ZIndex = 5
		lbl.Parent = btn

		btn.MouseButton1Click:Connect(function()
			selectedPlayer = plr
			targetLabel.Text = "target: " .. plr.Name
			targetLabel.TextColor3 = C.text
			refreshPlayerList()
		end)
	end
end

refreshPlayerList()
refreshBtn.MouseButton1Click:Connect(refreshPlayerList)
Players.PlayerAdded:Connect(refreshPlayerList)
Players.PlayerRemoving:Connect(function(plr)
	if selectedPlayer == plr then
		selectedPlayer = nil
		targetLabel.Text = "target: —"
		targetLabel.TextColor3 = C.sub
	end
	refreshPlayerList()
end)

local boomBtn = Instance.new("TextButton")
boomBtn.Size = UDim2.new(1, -24, 0, 56)
boomBtn.Position = UDim2.new(0, 12, 0, 326)
boomBtn.BackgroundColor3 = C.danger
boomBtn.BorderSizePixel = 0
boomBtn.Text = "boom"
boomBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
boomBtn.Font = Enum.Font.GothamBlack
boomBtn.TextSize = 26
boomBtn.AutoButtonColor = false
boomBtn.ZIndex = 3
boomBtn.Parent = tabMain

local boomCorner = Instance.new("UICorner")
boomCorner.CornerRadius = UDim.new(0, 12)
boomCorner.Parent = boomBtn

local boomGrad = Instance.new("UIGradient")
boomGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, C.danger),
	ColorSequenceKeypoint.new(1, C.dangerHi),
})
boomGrad.Rotation = 90
boomGrad.Parent = boomBtn

boomBtn.MouseEnter:Connect(function()
	boomBtn.TextTransparency = 0.12
end)
boomBtn.MouseLeave:Connect(function()
	boomBtn.TextTransparency = 0
end)

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -24, 0, 44)
statusLabel.Position = UDim2.new(0, 12, 0, 390)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = ""
statusLabel.TextColor3 = C.sub
statusLabel.Font = Enum.Font.Code
statusLabel.TextSize = 11
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextYAlignment = Enum.TextYAlignment.Top
statusLabel.TextWrapped = true
statusLabel.ZIndex = 4
statusLabel.Parent = tabMain

local function snapshotWorkspace()
	local s = {}
	for _, obj in ipairs(workspace:GetDescendants()) do
		s[obj] = true
	end
	return s
end

local function findNewObjects(beforeSet, timeout)
	timeout = timeout or 2
	local start = tick()
	while tick() - start < timeout do
		local new = {}
		for _, obj in ipairs(workspace:GetDescendants()) do
			if not beforeSet[obj] then
				table.insert(new, obj)
			end
		end
		if #new > 0 then
			task.wait(0.2)
			new = {}
			for _, obj in ipairs(workspace:GetDescendants()) do
				if not beforeSet[obj] then
					table.insert(new, obj)
				end
			end
			return new
		end
		task.wait(0.05)
	end
	return {}
end

local function findBombPart(list)
	for _, obj in ipairs(list) do
		if obj:IsA("BasePart") then
			local n = string.lower(obj.Name)
			local p = obj.Parent and string.lower(obj.Parent.Name) or ""
			if string.find(n, "bomb", 1, true) or string.find(p, "bomb", 1, true)
				or string.find(n, "ignite", 1, true) or string.find(p, "ignite", 1, true) then
				return obj
			end
		end
	end
	local best = nil
	local bestSize = 0
	for _, obj in ipairs(list) do
		if obj:IsA("BasePart") then
			local s = obj.Size.Magnitude
			if s > bestSize then
				best = obj
				bestSize = s
			end
		end
	end
	return best
end

local function movePartToPlayer(part, plr)
	local ch = plr.Character
	if not ch then
		return false, "no character"
	end
	local root = ch:FindFirstChild("HumanoidRootPart")
	if not root then
		return false, "no root part"
	end
	local target = CFrame.new(root.Position + Vector3.new(0, 3, 0))
	if part:IsA("Model") then
		part:PivotTo(target)
	elseif part:IsA("BasePart") then
		part.CFrame = target
	end
	return true, "boom · " .. plr.Name
end

boomBtn.MouseButton1Click:Connect(function()
	if not selectedPlayer then
		statusLabel.Text = "pick a target first"
		return
	end

	statusLabel.Text = "spawning bomb..."
	local before = snapshotWorkspace()
	spawnObject:InvokeServer(unpack({ bombTemplate, BOMB_ARGS_TEMPLATE }))
	task.wait(0.3)

	local newObjs = findNewObjects(before, 2)
	local bombPart = findBombPart(newObjs)
	if not bombPart then
		statusLabel.Text = "bomb not found"
		return
	end

	statusLabel.Text = "igniting..."
	toggleRemote:FireServer(unpack({ bombPart }))

	local start = tick()
	local changed = false
	while tick() - start < 0.6 do
		if not bombPart.Parent or bombPart.Name ~= "bomb" or bombPart.ClassName ~= "MeshPart" then
			changed = true
			break
		end
		task.wait(0.05)
	end
	if not changed then
		task.wait(math.max(0, 0.35 - (tick() - start)))
	end

	local ok, msg = movePartToPlayer(bombPart, selectedPlayer)
	statusLabel.Text = ok and ("✶ " .. msg) or ("✶ " .. msg)
end)

-- ESP
local espState = { enabled = false, box = true, names = true, health = true }
local espObjects = {}

makeToggle(tabESP, 10, "ESP enabled", false, function(v) espState.enabled = v end)
makeToggle(tabESP, 62, "Box highlight", true, function(v) espState.box = v end)
makeToggle(tabESP, 114, "Names", true, function(v) espState.names = v end)
makeToggle(tabESP, 166, "Health bar", true, function(v) espState.health = v end)

local function espDestroy(player)
	local d = espObjects[player]
	if not d then
		return
	end
	if d.box and d.box.Parent then
		d.box:Destroy()
	end
	if d.billboard and d.billboard.Parent then
		d.billboard:Destroy()
	end
	espObjects[player] = nil
end

local function espCreate(player)
	if player == localPlayer then
		return
	end
	local ch = player.Character
	if not ch then
		return
	end
	local root = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("Torso") or ch:FindFirstChild("UpperTorso")
	local hum = ch:FindFirstChildOfClass("Humanoid")
	if not root or not hum then
		return
	end

	espDestroy(player)

	local box = Instance.new("BoxHandleAdornment")
	box.Name = "ImmortalESPBox"
	box.Adornee = root
	box.Size = Vector3.new(4, 6, 4)
	box.AlwaysOnTop = true
	box.Transparency = 0.5
	box.Color3 = C.accent
	box.ZIndex = 5
	box.Parent = gui

	local bb = Instance.new("BillboardGui")
	bb.Name = "ImmortalESPBillboard"
	bb.Adornee = root
	bb.Size = UDim2.new(0, 140, 0, 50)
	bb.StudsOffset = Vector3.new(0, 4, 0)
	bb.AlwaysOnTop = true
	bb.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	bb.MaxDistance = 500
	bb.Parent = gui

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, 0, 0, 18)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = player.Name
	nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	nameLbl.TextStrokeTransparency = 0
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.TextSize = 13
	nameLbl.ZIndex = 10
	nameLbl.Parent = bb

	local hpBG = Instance.new("Frame")
	hpBG.Size = UDim2.new(1, 0, 0, 6)
	hpBG.Position = UDim2.new(0, 0, 0, 22)
	hpBG.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
	hpBG.BorderSizePixel = 0
	hpBG.ZIndex = 10
	hpBG.Parent = bb

	local hpBGCorner = Instance.new("UICorner")
	hpBGCorner.CornerRadius = UDim.new(0, 3)
	hpBGCorner.Parent = hpBG

	local hpFill = Instance.new("Frame")
	hpFill.Size = UDim2.new(1, 0, 1, 0)
	hpFill.BackgroundColor3 = C.good
	hpFill.BorderSizePixel = 0
	hpFill.ZIndex = 11
	hpFill.Parent = hpBG

	local hpFillCorner = Instance.new("UICorner")
	hpFillCorner.CornerRadius = UDim.new(0, 3)
	hpFillCorner.Parent = hpFill

	espObjects[player] = {
		box = box,
		billboard = bb,
		nameLabel = nameLbl,
		hpBG = hpBG,
		hpFill = hpFill,
		character = ch,
		root = root,
	}
end

task.spawn(function()
	while gui.Parent do
		task.wait(0.1)
		if not espState.enabled then
			for plr in pairs(espObjects) do
				espDestroy(plr)
			end
		else
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= localPlayer then
					local ch = plr.Character
					if not ch then
						espDestroy(plr)
					else
						local d = espObjects[plr]
						local root = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("Torso") or ch:FindFirstChild("UpperTorso")
						local hum = ch:FindFirstChildOfClass("Humanoid")
						if not root or not hum then
							espDestroy(plr)
						else
							if not d or d.character ~= ch or not d.box or not d.box.Parent then
								espCreate(plr)
								d = espObjects[plr]
							end
							if d then
								d.box.Adornee = root
								d.billboard.Adornee = root
								d.box.Visible = espState.box
								d.billboard.Enabled = espState.names or espState.health
								d.nameLabel.Visible = espState.names
								d.hpBG.Visible = espState.health
								local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
								d.hpFill.Size = UDim2.new(ratio, 0, 1, 0)
								if ratio > 0.5 then
									d.hpFill.BackgroundColor3 = C.good
								elseif ratio > 0.25 then
									d.hpFill.BackgroundColor3 = C.warn
								else
									d.hpFill.BackgroundColor3 = C.danger
								end
							end
						end
					end
				end
			end
		end
	end
end)

Players.PlayerRemoving:Connect(function(plr)
	espDestroy(plr)
end)

-- MOVE (FIXED)
local moveState = { speedOn = false, jumpOn = false, speed = 16, jump = 50 }

local function applyMove()
	local ch = localPlayer.Character
	if not ch then
		return
	end
	local hum = ch:FindFirstChildOfClass("Humanoid")
	if not hum then
		return
	end

	if moveState.speedOn and hum.WalkSpeed ~= moveState.speed then
		hum.WalkSpeed = moveState.speed
	end
	if moveState.jumpOn then
		if hum.UseJumpPower == false then
			hum.UseJumpPower = true
		end
		if hum.JumpPower ~= moveState.jump then
			hum.JumpPower = moveState.jump
		end
		if hum.JumpHeight ~= 0 then
			hum.JumpHeight = 0
		end
	end
end

makeToggle(tabMove, 10, "Speed override", false, function(v) moveState.speedOn = v end)
makeNumberInput(tabMove, 62, "WalkSpeed", 16, function(v)
	moveState.speed = v
	moveState.speedOn = true
	applyMove()
end)
makeToggle(tabMove, 114, "Jump override", false, function(v) moveState.jumpOn = v end)
makeNumberInput(tabMove, 166, "JumpPower", 50, function(v)
	moveState.jump = v
	moveState.jumpOn = true
	applyMove()
end)

RunService.Heartbeat:Connect(function()
	applyMove()
end)

task.spawn(function()
	while gui.Parent do
		task.wait(0.05)
		applyMove()
	end
end)

-- MISC
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -24, 0, 48)
resetBtn.Position = UDim2.new(0, 12, 0, 10)
resetBtn.BackgroundColor3 = C.danger
resetBtn.BorderSizePixel = 0
resetBtn.Text = "reset character"
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 15
resetBtn.AutoButtonColor = false
resetBtn.ZIndex = 3
resetBtn.Parent = tabMisc

local resetCorner = Instance.new("UICorner")
resetCorner.CornerRadius = UDim.new(0, 10)
resetCorner.Parent = resetBtn

resetBtn.MouseEnter:Connect(function() resetBtn.BackgroundColor3 = C.dangerHi end)
resetBtn.MouseLeave:Connect(function() resetBtn.BackgroundColor3 = C.danger end)
resetBtn.MouseButton1Click:Connect(function()
	local ch = localPlayer.Character
	if ch then
		local hum = ch:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.Health = 0
		end
	end
end)

local bindBtn = Instance.new("TextButton")
bindBtn.Size = UDim2.new(1, -24, 0, 48)
bindBtn.Position = UDim2.new(0, 12, 0, 68)
bindBtn.BackgroundColor3 = C.panel3
bindBtn.BorderSizePixel = 0
bindBtn.Text = "hide key: RightShift  ·  click to rebind"
bindBtn.TextColor3 = C.text
bindBtn.Font = Enum.Font.GothamBold
bindBtn.TextSize = 13
bindBtn.AutoButtonColor = false
bindBtn.ZIndex = 3
bindBtn.Parent = tabMisc

local bindCorner = Instance.new("UICorner")
bindCorner.CornerRadius = UDim.new(0, 10)
bindCorner.Parent = bindBtn

local hideKey = Enum.KeyCode.RightShift
local waitingForBind = false

bindBtn.MouseEnter:Connect(function() bindBtn.BackgroundColor3 = C.panel4 end)
bindBtn.MouseLeave:Connect(function() bindBtn.BackgroundColor3 = C.panel3 end)
bindBtn.MouseButton1Click:Connect(function()
	waitingForBind = true
	bindBtn.Text = "press any key..."
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if waitingForBind then
		if input.KeyCode ~= Enum.KeyCode.Unknown then
			hideKey = input.KeyCode
			bindBtn.Text = "hide key: " .. hideKey.Name .. "  ·  click to rebind"
			waitingForBind = false
		end
		return
	end

	if input.KeyCode == hideKey then
		gui.Enabled = not gui.Enabled
	end
end)

switchTab("main")
