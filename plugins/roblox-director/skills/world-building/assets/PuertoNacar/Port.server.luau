local Players = game:GetService("Players")
local Route = require(script.Parent.Route)
local sessions = {}
local names = { Jardin = "Jardín", Arco = "Arco", Taller = "Taller", Muelle = "Muelle" }
local function show(p, msg)
	local s = sessions[p]
	if not s then
		return
	end
	local todo = {}
	for _, key in { "Jardin", "Arco", "Taller" } do
		if not s.progress[key] then
			table.insert(todo, names[key])
		end
	end
	local goal = if s.progress.Muelle
		then "Ruta completa · Explora el puerto"
		elseif #todo == 0 then "Vuelve a la señal del muelle"
		else "Enciende las señales · " .. table.concat(todo, " / ")
	s.label.Text = goal .. "\n" .. msg
end
local function join(p)
	if sessions[p] then
		return
	end
	local gui = p:WaitForChild("PlayerGui", 15)
	if not gui or p.Parent ~= Players or sessions[p] then
		return
	end
	local hud = Instance.new("ScreenGui")
	hud.ResetOnSpawn = false
	hud.Name = "Puerto"
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(0.9, 0, 0, 66)
	l.Position = UDim2.fromScale(0.5, 0.025)
	l.AnchorPoint = Vector2.new(0.5, 0)
	l.BackgroundColor3 = Color3.fromRGB(20, 45, 62)
	l.BackgroundTransparency = 0.08
	l.TextColor3 = Color3.fromRGB(255, 241, 204)
	l.Font = Enum.Font.GothamMedium
	l.TextScaled = true
	l.TextWrapped = true
	local cap = Instance.new("UITextSizeConstraint")
	cap.MaxTextSize = 19
	cap.Parent = l
	l.Parent = hud
	hud.Parent = gui
	sessions[p] = { progress = {}, label = l, last = 0 }
	show(p, "Rodea el faro para ver el arco. Regresa al muelle al final.")
end
Players.PlayerAdded:Connect(join)
Players.PlayerRemoving:Connect(function(p)
	sessions[p] = nil
end)
for _, p in Players:GetPlayers() do
	task.spawn(join, p)
end
for key, title in names do
	local target = assert(workspace:FindFirstChild("Bell" .. key))
	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = if key == "Muelle" then "Finalizar" else "Encender"
	prompt.ObjectText = title
	prompt.RequiresLineOfSight = false
	prompt.MaxActivationDistance = 9
	prompt.HoldDuration = 0.25
	prompt.Parent = target
	prompt.Triggered:Connect(function(p)
		local s = sessions[p]
		local char = p.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not s or not root or not hum or hum.Health <= 0 or os.clock() < s.last then
			return
		end
		s.last = os.clock() + 0.35
		local result = Route.visit(s.progress, key, (root.Position - target.Position).Magnitude)
		show(p, title .. " · " .. result)
	end)
end
