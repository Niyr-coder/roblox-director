--!strict
local player = game:GetService("Players").LocalPlayer
local event = game:GetService("ReplicatedStorage"):WaitForChild("RoundAdmin", 10)
if not event or not event:IsA("RemoteEvent") then
	return
end
local remote = event
local gui = Instance.new("ScreenGui")
gui.Name = "RoundPanel"
gui.ResetOnSpawn = false
gui.Enabled = false
gui.Parent = player:WaitForChild("PlayerGui")
local button = Instance.new("TextButton")
button.AnchorPoint = Vector2.new(1, 0)
button.Position = UDim2.new(1, -12, 0, 12)
button.Size = UDim2.fromOffset(224, 56)
button.BackgroundColor3 = Color3.fromRGB(23, 39, 58)
button.TextColor3 = Color3.fromRGB(241, 249, 255)
button.Font = Enum.Font.GothamMedium
button.TextSize = 15
button.Parent = gui
Instance.new("UICorner", button)
local pending = false
local function render()
	gui.Enabled = player:GetAttribute("CanPauseRounds") == true
	button.Text = if pending
		then "Consultando estado…"
		elseif remote:GetAttribute("Paused") == true then "Reanudar nuevas rondas"
		else "Pausar nuevas rondas"
end
player:GetAttributeChangedSignal("CanPauseRounds"):Connect(render)
remote:GetAttributeChangedSignal("Paused"):Connect(render)
button.Activated:Connect(function()
	if pending or not gui.Enabled then
		return
	end
	pending = true
	render()
	remote:FireServer(remote:GetAttribute("Paused") ~= true)
	task.delay(1.25, function()
		pending = false
		render()
	end)
end)
render()
