local cas = game:GetService("ContextActionService")
local player = game.Players.LocalPlayer
local remote = game.ReplicatedStorage:WaitForChild("Action")
local ui = Instance.new("ScreenGui")
ui.Name = "VigiaHUD"
ui.ResetOnSpawn = false
ui.Parent = player:WaitForChild("PlayerGui")
local text = Instance.new("TextLabel")
text.Size = UDim2.new(0.88, 0, 0, 64)
text.Position = UDim2.fromScale(0.06, 0.025)
text.Font = Enum.Font.GothamBold
text.TextSize = 16
text.TextWrapped = true
text.BackgroundColor3 = Color3.fromHex("142639")
text.BackgroundTransparency = 0.15
text.TextColor3 = Color3.new(1, 1, 1)
text.Parent = ui
local help = "Mira al Vigía · Q/X corte · E/Y rayo · F/B guardia"
text.Text = help
local seq, last = 0, 0
local function bind(key, label, k, pad, y)
	local name = "Vigia_" .. key
	cas:BindAction(name, function(_, state)
		if state == Enum.UserInputState.Begin and player.Character then
			seq += 1
			remote:FireServer(player.Character, seq, key)
		end
		return Enum.ContextActionResult.Sink
	end, true, k, pad)
	cas:SetTitle(name, label)
	cas:SetPosition(name, UDim2.new(1, -112, 1, y))
end
bind("Cut", "Corte", Enum.KeyCode.Q, Enum.KeyCode.ButtonX, -145)
bind("Ray", "Rayo", Enum.KeyCode.E, Enum.KeyCode.ButtonY, -208)
bind("Guard", "Cubrir", Enum.KeyCode.F, Enum.KeyCode.ButtonB, -271)
remote.OnClientEvent:Connect(function(msg)
	last += 1
	local ticket = last
	text.Text = msg .. "\n" .. help
	task.delay(1.6, function()
		if last == ticket then
			text.Text = help
		end
	end)
end)
script.Destroying:Connect(function()
	for _, key in { "Cut", "Ray", "Guard" } do
		cas:UnbindAction("Vigia_" .. key)
	end
	ui:Destroy()
end)
print("VIGIA_CLIENT_READY")
