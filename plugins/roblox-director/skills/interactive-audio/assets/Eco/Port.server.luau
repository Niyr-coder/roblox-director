--!strict
-- Sesión ilustrativa. Un único escritor para el tiempo de alerta.
local channel = game:GetService("ReplicatedStorage"):WaitForChild("Eco")
local part = Instance.new("Part")
part.Name = "EcoBeacon"
part.Anchored = true
part.Size = Vector3.new(2, 6, 2)
part.Position = Vector3.new(0, 3, -14)
part.CanCollide = false
part.Material = Enum.Material.Neon
part.Color = Color3.fromRGB(255, 182, 54)
local prompt = Instance.new("ProximityPrompt")
prompt.ActionText = "Signal / Avisar"
prompt.ObjectText = "Pier / Muelle"
prompt.MaxActivationDistance = 10
prompt.RequiresLineOfSight = true
prompt.Parent = part
local last = -math.huge
channel:SetAttribute("Epoch", workspace:GetServerTimeNow())
prompt.Triggered:Connect(function(player)
	local now = workspace:GetServerTimeNow()
	if now - last < 12 then return end
	local actor = player.Character
	local root = actor and actor:FindFirstChild("HumanoidRootPart")
	local human = actor and actor:FindFirstChildOfClass("Humanoid")
	if not actor or not root or not root:IsA("BasePart") or not human or human.Health <= 0 then return end
	local delta = part.Position - root.Position
	if delta.Magnitude > 10 then return end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {actor}
	local hit = workspace:Raycast(root.Position, delta, params)
	if hit and hit.Instance ~= part then return end
	last = now
	channel:SetAttribute("Signal", now)
	prompt.Enabled = false
	task.delay(12, function()
		if part.Parent and last == now then prompt.Enabled = true end
	end)
end)
part.Parent = workspace
