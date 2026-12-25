-- Local UX simulation. No remotes or real inventory.
local Gui = game:GetService("GuiService")
local Input = game:GetService("UserInputService")
local F = require(game.ReplicatedStorage:WaitForChild("Flow"))
local s = F.new()
local screen = Instance.new("ScreenGui")
screen.Name = "Faro"
screen.ResetOnSpawn = false
screen.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
screen.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local panel = Instance.new("ScrollingFrame")
panel.Size = UDim2.fromScale(0.9, 0.82)
local cap = Instance.new("UISizeConstraint")
cap.MaxSize = Vector2.new(420, 410)
cap.Parent = panel
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.BackgroundColor3 = Color3.fromHex("112C39")
panel.AutomaticCanvasSize = Enum.AutomaticSize.Y
panel.CanvasSize = UDim2.new()
panel.ScrollBarThickness = 5
panel.BorderSizePixel = 0
panel.Parent = screen
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = panel
local function row(i, label, isButton)
	local x = Instance.new(if isButton then "TextButton" else "TextLabel")
	x.LayoutOrder = i
	x.Text = label
	x.Size = UDim2.new(1, -32, 0, 50)
	x.AutomaticSize = Enum.AutomaticSize.Y
	x.TextWrapped = true
	x.Font = Enum.Font.GothamBold
	x.TextSize = 18
	x.BackgroundTransparency = if isButton then 0 else 1
	x.BackgroundColor3 = Color3.fromHex("A2EADD")
	x.TextColor3 = Color3.fromHex(if isButton then "112C39" else "FFF6E1")
	Instance.new("UICorner", x)
	x.Parent = panel
	return x
end
row(1, "FARO   /   Prueba local", false)
local info = row(2, "", false)
local mode = row(3, "", true)
local action = row(4, "Equipar", true)
local nav = row(5, "Ver ficha", true)
local reset = row(6, "Otra ronda", true)
local modes = { "Normal", "Rechazo", "Tardía" }
local m = 1
local function render(focus)
	info.Text = (if s.active then "Bruma · equipada" else "Bruma · disponible") .. "\n" .. s.note
	mode.Visible = s.open and not s.pending and not s.active
	mode.Text = "Respuesta · " .. modes[m]
	action.Visible = mode.Visible
	nav.Text = if s.open then "Volver a mochila" else "Ver ficha"
	reset.Visible = s.active and not s.open
	if focus and Input.PreferredInput == Enum.PreferredInput.Gamepad then
		Gui.SelectedObject = if action.Visible then action else nav
	end
end
nav.Activated:Connect(function()
	F.toggle(s)
	render(true)
end)
mode.Activated:Connect(function()
	m = m % 3 + 1
	render(false)
end)
reset.Activated:Connect(function()
	if not s.pending then
		s = F.new()
		render(true)
	end
end)
action.Activated:Connect(function()
	local state = s
	local id = F.request(state)
	if not id then
		return
	end
	local how = m
	render(true)
	task.delay(1, function()
		if state == s and s.pending == id then
			F.timeout(s, id)
			render(false)
		end
	end)
	task.delay(if how == 3 then 2.5 else 0.4, function()
		if state ~= s then
			return
		end
		local same = s.epoch == s.owner
		F.resolve(s, id, how ~= 2)
		render(same)
	end)
end)
Input.InputBegan:Connect(function(key, processed)
	if not processed and key.KeyCode == Enum.KeyCode.ButtonB and s.open then
		F.toggle(s)
		render(true)
	end
end)
Input:GetPropertyChangedSignal("PreferredInput"):Connect(function()
	render(true)
end)
render(true)
